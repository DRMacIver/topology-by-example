---
name: Compact subsets under projective Rothberger selection and a small diagonal
kind: implication
hypotheses: [functionally-hausdorff, small-diagonal, projectively-rothberger]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.SmallDiagonal.compactSetsCountable_of_projectivelyRothberger
---
## Statement

A [functionally Hausdorff](../properties/functionally-hausdorff.md),
[projectively Rothberger](../properties/projectively-rothberger.md)
space with a [small diagonal](../properties/small-diagonal.md)
has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

A compact subspace is pseudocompact and its inclusion is a continuous
injection. Thus [it is scattered](projectively-rothberger-pseudocompact-injections.md).
It is also regular and Lindelöf, and
[inherits a small diagonal](small-diagonal-injections.md).
These conditions [force countability](lindelof-regular-scattered-small-diagonal-imply-countable.md).
$\blacksquare$
