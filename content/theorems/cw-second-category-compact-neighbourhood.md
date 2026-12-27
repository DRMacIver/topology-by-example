---
name: A CW-complex of second category has a point with a compact neighbourhood
kind: implication
hypotheses: [cw-complex, second-category]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.CWComplexes.cw_not_nowhereLocallyCompact_of_secondCategory
---
## Statement

A [CW-complex](../properties/cw-complex.md) of
[second category](../properties/second-category.md) cannot be
[nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

At least one closed skeleton has nonempty interior, since countably
many skeleta cover the space. In this interior choose a cell of
largest dimension among those meeting it. Its intersection with the
interior is nonempty and open in the whole complex. The closure of
that cell is a compact neighbourhood of every point in the
intersection. $\blacksquare$
