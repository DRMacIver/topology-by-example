---
name: Compact CW-complexes are finite-dimensional
kind: implication
hypotheses:
- cw-complex
- compact
conclusion: finite-dimensional
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_finiteDimensional
---
## Statement

Every [compact](../properties/compact.md) [CW-complex](../properties/cw-complex.md) is [finite-dimensional](../properties/finite-dimensional.md).

## Proof

A compact CW-complex has finitely many cells. Ordering the cells by dimension and inducting on the cell count, removing a top-dimensional open cell leaves a closed subcomplex of smaller cell count, and attaching a single open Euclidean ball to a closed finite-dimensional subspace of a compact Hausdorff space preserves finite covering dimension by the shrinking and swelling lemmas. $\blacksquare$
