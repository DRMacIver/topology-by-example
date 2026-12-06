---
name: Uniform-height cones over non-countably-tight spaces are not radial
kind: transfer
operator: uniform-cone
clauses:
  - [arg1.countable-tightness, ~result.radial]
status: lean
lean: TopologyByExample.CompactHausdorff.uniformCone_not_radial_of_not_countablyTight
lean_proof: "fun hq ↦ by_contra fun hnp ↦ TopologyByExample.CompactHausdorff.uniformCone_not_radial_of_not_countablyTight hnp hq"
---
## Statement

If $X$ does not have [countable tightness](../properties/countable-tightness.md), then the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is not [radial](../properties/radial.md).

## Proof

The open cylinder $X \times (0, 1]$ sits inside $C_u(X)$ and contains $X \times [\tfrac{1}{2}, 1]$, which fails radiality because $X$ lacks countable tightness while $[\tfrac{1}{2}, 1]$ contains a nontrivial convergent sequence. $\blacksquare$
