---
name: '$k$-Rothberger matrix fan with $\alpha_{2}$ but not $\alpha_{1.5}$'
family: k-rothberger-matrices
construction: base
requires: [ch]
hypothesis: [two]
order: 2
witness:
  c: 'TopologyByExample.Alpha.Rothberger.Construction.two required_pos_ch'
witness_proofs:
  two: 'TopologyByExample.Alpha.Rothberger.Construction.two_spec required_pos_ch'
example: 'the fan using the ultrafilter test within each row and finiteness on the exceptional indices'
example_name: 'the $k$-Rothberger matrix fan with $\alpha_{2}$ but not $\alpha_{1.5}$'
lean:
  module: TopologyByExample.Spaces.AlphaRothberger
forms:
  subject: 'the $k$-Rothberger matrix fan with $\alpha_{2}$ but not $\alpha_{1.5}$'
---
## Definition

Take the [matrix fans](../../families/k-rothberger-matrices/index.md)
with $P=\alpha_{2}$ and $Q=\alpha_{1.5}$.
For the example, use the ultrafilter test within each row and finiteness on the exceptional indices.
This is the [bounding ideal](../matrix-alpha-2/index.md)
that [allows the required amalgamations](../matrix-alpha-2/alpha-2.md)
and [rules out the stronger ones for the rows](../matrix-alpha-2/alpha-1-5.md).

Assume the [continuum hypothesis](../../axioms/ch.md). Enumerate
all sequences of subsets of the grid and use the
[construction of the generators](../../families/k-rothberger-matrices/results/generators.md).

## Description

The fan is [$k$-Rothberger](../../families/k-rothberger-matrices/values/k-rothberger.md).
It satisfies [$\alpha_{2}$](../../families/k-rothberger-matrices/values/two-positive.md)
and fails [$\alpha_{1.5}$](../../families/k-rothberger-matrices/values/two-negative.md).
