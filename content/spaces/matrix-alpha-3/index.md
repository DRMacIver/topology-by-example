---
name: '$\alpha_{3}$ matrix space failing $\alpha_{2}$'
family: alpha-matrices
construction: base
requires: [ch]
hypothesis: [three]
order: 3
witness: {p: TopologyByExample.Alpha.Matrix.three}
witness_proofs: {three: rfl}
example: 'the matrix with the finiteness test within each row and the ultrafilter test on the exceptional indices'
example_name: 'the $\alpha_{3}$ matrix space failing $\alpha_{2}$'
lean:
  module: TopologyByExample.Spaces.General.Bundle24
forms:
  subject: 'the $\alpha_{3}$ matrix space failing $\alpha_{2}$'
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). In the
[matrix construction](../../families/alpha-matrices/index.md)
use the finiteness test within each row and the ultrafilter test on the exceptional indices. Take $P$ to be $\alpha_{3}$ and $Q$ to be $\alpha_{2}$.

## Description

The resulting space has [$\alpha_{3}$](alpha-3.md) and fails
[$\alpha_{2}$](alpha-2.md).
