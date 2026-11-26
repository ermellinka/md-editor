// Copies browser bundles that the renderer loads directly into renderer/vendor.
const fs = require('fs');
const path = require('path');
const root = path.join(__dirname, '..');
const files = [['node_modules/mermaid/dist/mermaid.min.js', 'renderer/vendor/mermaid.min.js']];
for (const [from, to] of files) {
  const source = path.join(root, from), target = path.join(root, to);
  if (!fs.existsSync(source)) { console.warn(`vendor: ${from} not found, skipping`); continue; }
  fs.mkdirSync(path.dirname(target), { recursive: true });
  fs.copyFileSync(source, target);
}
