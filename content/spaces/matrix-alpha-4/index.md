---
name: '$\alpha_{4}$ matrix space failing $\alpha_{3}$'
family: alpha-matrices
construction: base
requires: [ch]
hypothesis: [four]
order: 4
witness: {p: TopologyByExample.Alpha.Matrix.four}
witness_proofs: {four: rfl}
example: 'the matrix with the finiteness test twice'
example_name: 'the $\alpha_{4}$ matrix space failing $\alpha_{3}$'
lean:
  module: TopologyByExample.Spaces.General.Bundle24
forms:
  subject: 'the $\alpha_{4}$ matrix space failing $\alpha_{3}$'
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). In the
[matrix construction](../../families/alpha-matrices/index.md)
use the finiteness test twice. Take $P$ to be $\alpha_{4}$ and $Q$ to be $\alpha_{3}$.

## Description

The resulting space has [$\alpha_{4}$](alpha-4.md) and fails
[$\alpha_{3}$](alpha-3.md).
