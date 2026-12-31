---
name: '$k$-Rothberger matrix fan with $\alpha_{1.5}$ but not $\alpha_{1}$'
family: k-rothberger-matrices
construction: base
requires: [diamond]
hypothesis: [half]
order: 1
witness:
  c: 'TopologyByExample.Alpha.Rothberger.Construction.half required_pos_diamond'
witness_proofs:
  half: 'TopologyByExample.Alpha.Rothberger.Construction.half_spec required_pos_diamond'
example: 'the fan using the ultrafilter test both within the rows and on the exceptional indices'
example_name: 'the $k$-Rothberger matrix fan with $\alpha_{1.5}$ but not $\alpha_{1}$'
lean:
  module: TopologyByExample.Spaces.AlphaRothberger
forms:
  subject: 'the $k$-Rothberger matrix fan with $\alpha_{1.5}$ but not $\alpha_{1}$'
---
## Definition

Take the [matrix fans](../../families/k-rothberger-matrices/index.md)
with $P=\alpha_{1.5}$ and $Q=\alpha_{1}$.
For the example, use the ultrafilter test both within the rows and on the exceptional indices.
This is the [bounding ideal](../matrix-alpha-1-5/index.md)
that [allows the required amalgamations](../matrix-alpha-1-5/alpha-1-5.md)
and [rules out the stronger ones for the rows](../matrix-alpha-1-5/alpha-1.md).

Assume [diamond](../../axioms/diamond.md). Use a
[predicting list](../../families/k-rothberger-matrices/results/prediction.md)
and construct the
[generators](../../families/k-rothberger-matrices/results/generators.md)
using the [continuum hypothesis](../../theorems/diamond-implies-ch.md).

## Description

The fan is [$k$-Rothberger](../../families/k-rothberger-matrices/values/k-rothberger.md).
It satisfies [$\alpha_{1.5}$](../../families/k-rothberger-matrices/values/half-positive.md)
and fails [$\alpha_{1}$](../../families/k-rothberger-matrices/values/half-negative.md).
