/**
 * Purpose: local, decorative outline icons shared by BRGYSI surfaces.
 * Depends on: native SVG DOM only; no library, remote requests or stored input.
 * Debug: unknown keys fall back to a neutral document icon.
 */
const paths = Object.freeze({
  dashboard: 'M3 3h7v7H3z M14 3h7v7h-7z M3 14h7v7H3z M14 14h7v7h-7z',
  id: 'M3 5h18v14H3z M7 10h3 M7 14h3 M14 10h4 M14 14h4',
  qr: 'M3 3h7v7H3z M14 3h7v7h-7z M3 14h7v7H3z M14 14h3v3h4 M14 21h3 M21 14v3 M21 21h-1',
  people: 'M9 11a3 3 0 1 0 0-6 3 3 0 0 0 0 6z M3 20v-2a6 6 0 0 1 12 0v2 M16 5a3 3 0 0 1 0 6 M17 14a5 5 0 0 1 4 5v1',
  announcements: 'M3 10v4h5l8 4V6l-8 4z M8 14l2 6 M20 9v6',
  services: 'M4 8h16v13H4z M9 8V4h6v4 M4 13h16',
  document: 'M6 3h8l4 4v14H6z M14 3v5h4 M9 12h6 M9 16h6',
  photo: 'M3 5h18v14H3z M3 16l5-5 4 4 3-3 6 6 M16 9h.01',
  design: 'M4 4h16v16H4z M4 10h16 M10 10v10',
  settings: 'M4 6h16 M4 12h16 M4 18h16 M8 3v6 M15 9v6 M10 15v6',
  visibility: 'M2 12s4-6 10-6 10 6 10 6-4 6-10 6-10-6-10-6z M12 15a3 3 0 1 0 0-6 3 3 0 0 0 0 6z',
  usage: 'M4 19V5 M4 19h16 M8 15v-4 M12 15V8 M16 15v-6 M20 15V5',
  activity: 'M3 12h5l3-7 3 14 3-7h4',
  check: 'M5 12l4 4L19 6',
  alert: 'M12 8v5 M12 17h.01 M12 22a10 10 0 1 0 0-20 10 10 0 0 0 0 20z',
});
const aliases = Object.freeze({ verification:'id', officials:'people', 'directory-staff':'people', 'directory-functionaries':'people', editors:'people', disclosures:'document', forms:'document', pages:'document', gallery_items:'photo', covers:'photo', 'design-studio':'design' });
export function civicIcon(key, className = 'civic-icon') {
  const ns = 'http://www.w3.org/2000/svg';
  const svg = document.createElementNS(ns, 'svg');
  for (const [name, value] of Object.entries({ class:className, viewBox:'0 0 24 24', width:'24', height:'24', fill:'none', stroke:'currentColor', 'stroke-width':'1.65', 'stroke-linecap':'round', 'stroke-linejoin':'round', 'aria-hidden':'true', focusable:'false' })) svg.setAttribute(name, value);
  const path = document.createElementNS(ns, 'path');
  const name = Object.hasOwn(aliases, key) ? aliases[key] : key;
  path.setAttribute('d', Object.hasOwn(paths, name) ? paths[name] : paths.document);
  svg.append(path); return svg;
}
