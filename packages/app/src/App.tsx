import { createApp } from '@backstage/frontend-defaults';
import catalogPlugin from '@backstage/plugin-catalog/alpha';
import announcementsPlugin from '@backstage-community/plugin-announcements/alpha';
import { navModule } from './modules/nav';

export default createApp({
  features: [catalogPlugin, announcementsPlugin, navModule],
});
