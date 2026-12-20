/**
 * Purpose: verify grouped navigation and dashboard shortcuts without live writes.
 * Depends on: linkedom, mocked overview services and existing staff presentation modules.
 * Debug: inspect the filtered route set and unavailable metric labels when a source fails.
 */
import test from 'node:test';
import assert from 'node:assert/strict';
import { parseHTML } from 'linkedom';
import { groupStaffRoutes, STAFF_CONTENT_ROUTES } from '../assets/js/staff/workspace.js';
import { mountDashboard } from '../assets/js/staff/dashboard.js';

test('grouping keeps exactly the already-authorized routes without introducing privileges', () => {
  const routes = [{ key: 'dashboard' }, ...STAFF_CONTENT_ROUTES, { key: 'covers' }, { key: 'future' }];
  const groups = groupStaffRoutes(routes, false);
  const keys = groups.flatMap(group => group.items.map(route => route.key));
  assert.deepEqual([...keys].sort(), routes.map(route => route.key).sort());
  assert.equal(new Set(keys).size, keys.length);
  assert.ok(groups.some(group => group.label === 'TEMPORARY ACCESS'));
  assert.ok(!keys.includes('verification') && !keys.includes('editors'));
  assert.ok(groups.some(group => group.label === 'OTHER MODULES'));
});

test('dashboard editor shortcuts are public-content tools and failed directory totals stay unavailable', async () => {
  const { document } = parseHTML('<html><body><main></main></body></html>');
  globalThis.document = document;
  const root = document.querySelector('main');
  const cleanup = mountDashboard(root, {
    content: { overview: async () => [{ table: 'announcements', label: 'Announcements', total: 5, published: 3, recent: [] }] },
    directory: { overview: async () => { throw new Error('Unavailable'); } },
  }, false, () => true);
  try {
    await new Promise(resolve => setImmediate(resolve));
    const links = [...root.querySelectorAll('.dashboard-shortcut')].map(link => link.getAttribute('href'));
    assert.deepEqual(links, ['#announcements', '#services', '#forms', '#gallery_items']);
    const metrics = [...root.querySelectorAll('.metric-value')].map(node => node.textContent);
    assert.deepEqual(metrics, ['—', '—', '—']);
    assert.match(root.textContent, /Some content metrics could not be loaded/);
  } finally { cleanup(); }
});
