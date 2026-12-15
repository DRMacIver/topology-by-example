---
name: A nonopen path component after two successive extensions
kind: general
concerns:
  properties: [countable, t1, finite, open-path-components]
status: lean
lean: TopologyByExample.EulerComponents.not_open_paths
---
## Statement

If $D$ is a countably infinite [$T_1$](../properties/t1.md) space, the
[cofinite-point extension](../operators/cofinite-point.md) of its
[open extension](../operators/open-extension.md) fails to have
[open path components](../properties/open-path-components.md).

## Proof

The final point forms a
[singleton path component](cofinite-point-open-extension-singleton-path-component.md).
Its complement is infinite, so this singleton is not open. $\blacksquare$
