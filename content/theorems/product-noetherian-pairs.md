---
name: Products of strongly 2-homogeneous Noetherian spaces
kind: transfer
operator: product
clauses:
  - [~arg1.t1, ~arg1.connected, ~arg1.noetherian, ~arg1.strongly-2-homogeneous, ~arg2.t1, ~arg2.connected, ~arg2.noetherian, ~arg2.strongly-2-homogeneous, ~result.strongly-2-homogeneous, arg1.subsingleton, arg2.subsingleton]
status: lean
lean: TopologyByExample.HomeoGroups.ClosedLines.two
lean_proof: "fun _ _ _ _ _ _ _ _ h ↦ TopologyByExample.HomeoGroups.ClosedLines.two h"
---
## Statement

Let $X$ and $Y$ be [connected](../properties/connected.md)
[T₁](../properties/t1.md) spaces that are
[Noetherian](../properties/noetherian.md) and
[strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).
If $X\times Y$ is strongly 2-homogeneous, then at least one factor
has at most one point.

## Proof

Suppose each factor contains at least two points and hence is infinite.
Every pair of distinct points in a factor lies in an infinite closed set
whose subspace topology is cofinite. Indeed, the descending chain condition
gives a minimal infinite closed set. Its proper closed subsets are finite.
Strong 2-homogeneity takes a pair in this set to the given pair.

Two distinct points of the product lie in such a set if and only if
they have a coordinate in common. For the reverse implication, take
an infinite cofinite closed set in a slice as above, using that slices
are closed.

Conversely, let $S$ be an infinite closed subset of $X\times Y$ with
cofinite topology. It contains $(x,v)$ whenever it contains $(x,y)$
and $(u,v)$. Indeed, any basic open neighbourhood $A\times B$ of
$(x,v)$ meets $S$, since $A\times Y$ and $X\times B$ each miss only
finitely many points of $S$. If $x\ne u$ and $y\ne v$, both slices
of $S$ through $(x,y)$ are proper closed subsets of $S$, hence finite.
But every point of $S$ has its two coordinates represented on these
slices, which makes $S$ finite.

Thus sharing a coordinate is preserved by every homeomorphism. Both
kinds of pairs occur, so the action is not strongly 2-homogeneous. $\blacksquare$
