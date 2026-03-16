import { createApp } from '@backstage/frontend-defaults';
import catalogPlugin from '@backstage/plugin-catalog/alpha';
import { dynamicFrontendFeaturesLoader } from '@backstage/frontend-dynamic-feature-loader';
import { navModule } from './modules/nav';

export default createApp({
  features: [catalogPlugin, navModule, dynamicFrontendFeaturesLoader()],
});
