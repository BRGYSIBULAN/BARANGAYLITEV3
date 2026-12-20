/**
 * Purpose: assemble the data/auth services shared by all three app shells.
 * Depends on: core client/auth and the modules under data/.
 * Debug: follow a service name here to its implementation; tests inject a mock client.
 */
import { getClient } from './client.js?v=f63d469bee96';
import { createAuth } from './auth.js?v=f63d469bee96';
import { createContent } from '../data/content.js?v=f63d469bee96';
import { createSettings } from '../data/settings.js?v=f63d469bee96';
import { createVerification } from '../data/verification.js?v=f63d469bee96';
import { createStorage } from '../data/storage.js?v=f63d469bee96';
import { createEditors } from '../data/editors.js?v=f63d469bee96';
import { createApplications } from '../data/applications.js?v=f63d469bee96';
import { createDesign } from '../data/design.js?v=f63d469bee96';
import { createCovers } from '../data/covers.js?v=f63d469bee96';
import { createUsage } from '../data/usage.js?v=f63d469bee96';
import { createVisibility } from '../data/visibility.js?v=f63d469bee96';
import { createPermissions } from '../data/permissions.js?v=f63d469bee96';
import { createActivity } from '../data/activity.js?v=f63d469bee96';
import { createDirectory } from '../data/directory.js?v=f63d469bee96';

/** Dependency injection keeps tests away from production accounts and records. */
export function createServices(client) {
  const auth = createAuth(client);
  const content = createContent(client, auth);
  const directory = createDirectory(client, auth);
  const permissions = createPermissions(client, auth);
  const activity = createActivity(client, auth);
  return Object.freeze({
    auth, content, directory,
    settings: createSettings(client, auth),
    verification: createVerification(client, auth),
    storage: createStorage(client, auth, content),
    editors: createEditors(client, auth),
    applications: createApplications(client, auth),
    design: createDesign(client, auth),
    covers: createCovers(client, auth),
    visibility: createVisibility(client, auth),
    usage: createUsage(client, auth),
    permissions,
    activity,
  });
}
/** Browser entry point: service wrappers share the single configured client. */
export const getServices = () => createServices(getClient());
