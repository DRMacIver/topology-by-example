---
name: Closed-point wedges mixing a crowded locally compact Hausdorff summand with a nowhere locally compact summand are not countable dense homogeneous
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.t2, ~result.second-countable, ~arg1.locally-compact, arg1.has-isolated-point, ~arg2.nowhere-locally-compact, ~result.countable-dense-homogeneous]
exchange: true
status: lean
lean: TopologyByExample.PolishSpaces.wedge_not_cdh_of_lc_crowded_nlc
lean_proof: "fun hX hY ht2 hsc hlc hnlc hcdh ↦ by let := hX; let := hY; let := ht2; let := hsc; let := hlc; let := hnlc; exact Classical.byContradiction fun hno ↦ TopologyByExample.PolishSpaces.wedge_not_cdh_of_lc_crowded_nlc hno hcdh"
---
## Statement

If $X$ is [Hausdorff](../properties/t2.md), [locally compact](../properties/locally-compact.md), and has no [isolated point](../properties/has-isolated-point.md), $Y$ is [nowhere locally compact](../properties/nowhere-locally-compact.md), both [have closed points](../properties/has-closed-point.md), and $X \vee Y$ is [second-countable](../properties/second-countable.md), then $X \vee Y$ is not [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

The same holds with the two summands exchanged.

## Proof

The set of points admitting a compact neighbourhood is an autohomeomorphism-invariant open subset whose closure contains the glued point, which lacks a compact neighbourhood; in a second-countable countable dense homogeneous space every invariant open set is closed.

Exchanging the two summands changes the wedge sum only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
