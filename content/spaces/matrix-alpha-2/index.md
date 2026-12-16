---
name: '$\alpha_{2}$ matrix space failing $\alpha_{1.5}$'
family: alpha-matrices
construction: base
requires: [ch]
hypothesis: [two]
order: 2
witness: {p: TopologyByExample.Alpha.Matrix.two}
witness_proofs: {two: rfl}
example: 'the matrix with the ultrafilter test within each row and the finiteness test on the exceptional indices'
example_name: 'the $\alpha_{2}$ matrix space failing $\alpha_{1.5}$'
lean:
  module: TopologyByExample.Spaces.AlphaSeparations
forms:
  subject: 'the $\alpha_{2}$ matrix space failing $\alpha_{1.5}$'
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). In the
[matrix construction](../../families/alpha-matrices/index.md)
use the ultrafilter test within each row and the finiteness test on the exceptional indices. Take $P$ to be $\alpha_{2}$ and $Q$ to be $\alpha_{1.5}$.

## Description

The resulting space has [$\alpha_{2}$](alpha-2.md) and fails
[$\alpha_{1.5}$](alpha-1-5.md).
