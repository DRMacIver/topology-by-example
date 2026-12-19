---
name: An isolated point in nonempty semi-Hausdorff strongly Choquet Rothberger spaces
kind: implication
hypotheses: [strongly-choquet, semi-hausdorff, rothberger, ~empty-space-property]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.SatE.isolated_of_choquet_rothberger
lean_proof: "@TopologyByExample.SatE.isolated_of_choquet_rothberger X t h1 h2 h3 (not_isEmpty_iff.mp h4)"
---
## Statement

A nonempty [strongly Choquet](../properties/strongly-choquet.md)
[semi-Hausdorff](../properties/semi-hausdorff.md)
[Rothberger](../properties/rothberger.md) space has an
[isolated point](../properties/has-isolated-point.md).

## Proof

There is a point $p$ whose regular open neighbourhoods all contain
a [common nonempty open set](choquet-rothberger-regular-open-region.md)
$W$. Every other point is omitted by some regular open neighbourhood
of $p$, so $W=\{p\}$. $\blacksquare$
