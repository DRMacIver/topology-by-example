---
name: Continuous maps to Hausdorff spaces are constant
status: lean
lean: TopologyByExample.OpcRationals.apply_eq_apply
order: 2
---
## Statement

Let $Y$ be a Hausdorff space. Every continuous map $f \colon X^* \to Y$ is
constant.

## Proof

Every neighbourhood of $\infty$ [is dense](neighbourhoods-of-infinity-dense.md), so this is
the theorem that
[if every neighbourhood of a point is dense, every continuous map to a Hausdorff space is constant](../../../theorems/dense-neighbourhoods-continuous-maps-constant.md).
$\blacksquare$

The space $X^*$ is nonetheless not
[hyperconnected](../../../properties/hyperconnected.md): the sets
$(0, 1) \cap \mathbb{Q}$ and $(2, 3) \cap \mathbb{Q}$ are disjoint nonempty
open subsets of $X^*$.
