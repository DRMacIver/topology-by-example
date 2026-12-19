---
name: Testing maps from compactly generated domains with countable closed sets
kind: general
concerns:
  properties: [k2-space, countably-compact, compact, sequential, unique-sequential-limits]
status: lean
lean: TopologyByExample.continuous_of_compactlyGenerated_of_countable_closed_preimages
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[unique sequential limits](../properties/unique-sequential-limits.md).
Suppose every closed [countably compact](../properties/countably-compact.md) subset of $X$ is compact.
If $Y$ is [compactly generated](../properties/k2-space.md) and
$f\colon Y\to X$ has closed inverse images of countable closed
sets, then $f$ is continuous.

## Proof

Test $f$ by precomposing with a continuous map $g\colon K\to Y$
from a compact Hausdorff space. The composite has closed inverse
images of countable closed sets. Its range is
[closed](countable-closed-test-compact-images.md) and
[countably compact](countable-closed-test-countably-compact-images.md),
hence compact. As $K$ is regular, the
[compact domain criterion](countable-closed-test-compact-domain.md)
makes $f\circ g$ continuous. This suffices for every inverse
image under $f$ of a closed set to be closed, by compact generation. $\blacksquare$
