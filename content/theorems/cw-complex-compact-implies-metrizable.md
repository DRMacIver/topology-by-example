---
name: Compact CW-complexes are metrizable
kind: implication
hypotheses:
- cw-complex
- compact
conclusion: metrizable
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_metrizable
---
## Statement

Every [compact](../properties/compact.md) [CW-complex](../properties/cw-complex.md) is [metrizable](../properties/metrizable.md).

## Proof

A compact CW-complex has finitely many cells and is therefore a closed quotient of a finite disjoint union of compact Euclidean balls. Such a quotient is second-countable, and a compact Hausdorff second-countable space is metrizable. $\blacksquare$
