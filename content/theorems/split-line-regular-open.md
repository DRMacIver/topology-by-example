---
name: 'Semiregular and strongly locally homogeneous subspaces of a split Luzin refinement are countable'
kind: general
concerns:
  properties: [semiregular, strongly-locally-homogeneous, countable, countable-dimensional]
status: lean
lean: TopologyByExample.SplitLuzin.countable_if
---
## Statement

Let $S$ be a Luzin subset of the real line, an uncountable set meeting
every meagre set in a countable set. A subspace of the
[split refinement](split-line-omega-covers.md) $T(S)$ is countable
if it is [semiregular](../properties/semiregular.md) or
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

By the [projection formula](split-line-luzin-closures.md) and the
[hereditary Rothberger test](closure-gap-hereditary-rothberger.md),
every subspace is Lindelöf. In particular all discrete subspaces
are countable. All countable sets are closed directly from the
definition of the topology.

For any subspace $A$, restrict the label map $p$ to $A$. The inverse
image of each nowhere dense real set is countable since $S$ is Luzin
and the fibres are finite. If $U=A\cap V$ with $V$ open in $T(S)$,
then
$$
(A\cap p^{-1}(\overline{p(U)}))\setminus U
\subseteq p^{-1}(\overline{p(V)})\setminus V
$$
is countable. The [projection test](regular-open-countable-transversal.md)
gives a countable subset $D$ meeting every nonempty regular open
set of $A$.

This makes $D$ dense if $A$ is semiregular. The same holds under
strong local homogeneity by the
[regular open density theorem](regular-open-density-supported.md),
since the split refinement is Hausdorff. Indeed, the clopen cuts
at real labels separate its points. As $D$ is closed, $A=D$. $\blacksquare$
