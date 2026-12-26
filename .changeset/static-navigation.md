---
'react-body-highlighter': patch
---

The arrow-key order ships as a precomputed table instead of being worked out from the polygons at import, which takes about 0.3 kB off the bundle. Keyboard behaviour is unchanged.
