---
name: '$k$-Rothberger matrix fan with $\alpha_{3}$ but not $\alpha_{2}$'
family: k-rothberger-matrices
construction: base
requires: [ch]
hypothesis: [three]
order: 3
witness:
  c: 'TopologyByExample.Alpha.Rothberger.Construction.three required_pos_ch'
witness_proofs:
  three: 'TopologyByExample.Alpha.Rothberger.Construction.three_spec required_pos_ch'
example: 'the fan using finiteness within each row and the ultrafilter test on the exceptional indices'
example_name: 'the $k$-Rothberger matrix fan with $\alpha_{3}$ but not $\alpha_{2}$'
lean:
  module: TopologyByExample.Spaces.AlphaRothberger
forms:
  subject: 'the $k$-Rothberger matrix fan with $\alpha_{3}$ but not $\alpha_{2}$'
---
## Definition

Take the [matrix fans](../../families/k-rothberger-matrices/index.md)
with $P=\alpha_{3}$ and $Q=\alpha_{2}$.
For the example, use finiteness within each row and the ultrafilter test on the exceptional indices.
This is the [bounding ideal](../matrix-alpha-3/index.md)
that [allows the required amalgamations](../matrix-alpha-3/alpha-3.md)
and [rules out the stronger ones for the rows](../matrix-alpha-3/alpha-2.md).

Assume the [continuum hypothesis](../../axioms/ch.md). Enumerate
all sequences of subsets of the grid and use the
[construction of the generators](../../families/k-rothberger-matrices/results/generators.md).

## Description

The fan is [$k$-Rothberger](../../families/k-rothberger-matrices/values/k-rothberger.md).
It satisfies [$\alpha_{3}$](../../families/k-rothberger-matrices/values/three-positive.md)
and fails [$\alpha_{2}$](../../families/k-rothberger-matrices/values/three-negative.md).
