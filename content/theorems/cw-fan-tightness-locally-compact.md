---
name: A CW-complex with countable fan tightness is locally compact
kind: implication
hypotheses: [cw-complex, countable-fan-tightness]
conclusion: locally-compact
status: lean
lean: TopologyByExample.CWComplexes.cw_locallyCompact_of_fanTightness
---
## Statement

Every [CW-complex](../properties/cw-complex.md) with
[countable fan tightness](../properties/countable-fan-tightness.md)
is [locally compact](../properties/locally-compact.md).

## Proof

Each compact subset of a CW-complex meets only finitely many open
cells. A CW-complex is [sequential](cw-complex-implies-sequential.md),
hence a $k_1$-space. The family of open cells is therefore
[locally finite](compact-finite-families-fan-tightness.md).
Each point has a neighbourhood contained in the union of finitely
many closed cells. Their union is compact, giving local compactness
since the complex is [Hausdorff](cw-complex-implies-t2.md).
$\blacksquare$
