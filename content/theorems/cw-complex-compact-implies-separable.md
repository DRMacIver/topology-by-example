---
name: Compact CW-complexes are separable
kind: implication
hypotheses:
- cw-complex
- compact
conclusion: separable
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_separable
---
## Statement

Every [compact](../properties/compact.md) [CW-complex](../properties/cw-complex.md) is [separable](../properties/separable.md).

## Proof

A compact subset of a CW-complex meets only finitely many open cells, so a compact CW-complex is a finite union of closed cells, each the continuous image of a separable closed Euclidean ball. $\blacksquare$
