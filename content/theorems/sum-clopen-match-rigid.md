---
name: Rigidity of a sum in terms of its clopen subspaces
kind: general
concerns: {properties: [rigid], operators: [sum]}
status: lean
lean: TopologyByExample.IndependentProjection.rigidSpace_sum_iff
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ is
[rigid](../properties/rigid.md) if and only if $X$ and $Y$ are both rigid
and no nonempty clopen subspace of $X$ is homeomorphic to a clopen
subspace of $Y$.

## Proof

Rigidity [passes to the summands](sum-not-rigid-clauses.md).
A homeomorphism between nonempty clopen subspaces of opposite summands
would allow a point to [move from one summand to the other](sum-clopen-match.md).

Conversely, if there are no such subspaces then no point can move
from $X$ to $Y$. Applying this also to inverse maps rules out movement
from $Y$ to $X$. Thus each self-homeomorphism of the sum restricts to
self-homeomorphisms of both summands. By rigidity both are the identity.
$\blacksquare$
