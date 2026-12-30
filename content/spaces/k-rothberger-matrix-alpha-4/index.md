---
name: '$k$-Rothberger matrix fan with $\alpha_{4}$ but not $\alpha_{3}$'
family: k-rothberger-matrices
construction: base
requires: [ch]
hypothesis: [four]
order: 4
witness:
  c: 'TopologyByExample.Alpha.Rothberger.Construction.four required_pos_ch'
witness_proofs:
  four: 'TopologyByExample.Alpha.Rothberger.Construction.four_spec required_pos_ch'
example: 'the fan using the finiteness test both within the rows and on the exceptional indices'
example_name: 'the $k$-Rothberger matrix fan with $\alpha_{4}$ but not $\alpha_{3}$'
lean:
  module: TopologyByExample.Spaces.AlphaRothberger
forms:
  subject: 'the $k$-Rothberger matrix fan with $\alpha_{4}$ but not $\alpha_{3}$'
---
## Definition

Take the [matrix fans](../../families/k-rothberger-matrices/index.md)
with $P=\alpha_{4}$ and $Q=\alpha_{3}$.
For the example, use the finiteness test both within the rows and on the exceptional indices.
This is the [bounding ideal](../matrix-alpha-4/index.md)
that [allows the required amalgamations](../matrix-alpha-4/alpha-4.md)
and [rules out the stronger ones for the rows](../matrix-alpha-4/alpha-3.md).

Assume the [continuum hypothesis](../../axioms/ch.md). Enumerate
all sequences of subsets of the grid and use the
[construction of the generators](../../families/k-rothberger-matrices/results/generators.md).

## Description

The fan is [$k$-Rothberger](../../families/k-rothberger-matrices/values/k-rothberger.md).
It satisfies [$\alpha_{4}$](../../families/k-rothberger-matrices/values/four-positive.md)
and fails [$\alpha_{3}$](../../families/k-rothberger-matrices/values/four-negative.md).
