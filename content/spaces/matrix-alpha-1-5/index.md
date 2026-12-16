---
name: '$\alpha_{1.5}$ matrix space failing $\alpha_{1}$'
family: alpha-matrices
construction: base
requires: [ch]
hypothesis: [half]
order: 1
witness: {p: TopologyByExample.Alpha.Matrix.half}
witness_proofs: {half: rfl}
example: 'the matrix with the ultrafilter test twice'
example_name: 'the $\alpha_{1.5}$ matrix space failing $\alpha_{1}$'
lean:
  module: TopologyByExample.Spaces.General.Bundle24
forms:
  subject: 'the $\alpha_{1.5}$ matrix space failing $\alpha_{1}$'
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). In the
[matrix construction](../../families/alpha-matrices/index.md)
use the ultrafilter test twice. Take $P$ to be $\alpha_{1.5}$ and $Q$ to be $\alpha_{1}$.

## Description

The resulting space has [$\alpha_{1.5}$](alpha-1-5.md) and fails
[$\alpha_{1}$](alpha-1.md).
