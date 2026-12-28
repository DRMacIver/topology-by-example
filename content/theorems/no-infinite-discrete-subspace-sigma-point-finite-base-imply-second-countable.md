---
name: 'Counting members of a σ-point-finite base'
kind: implication
hypotheses: [no-infinite-discrete-subspace, sigma-point-finite-base]
conclusion: second-countable
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.secondCountable
---
## Statement

A space with [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
and a [σ-point-finite base](../properties/sigma-point-finite-base.md)
is [second countable](../properties/second-countable.md).

## Proof

Consider one point-finite family $\mathcal B$ of basic open sets and
write $I(x)=\{U\in\mathcal B:x\in U\}$. Fix $n$ and choose one point
$x$ for each distinct value of $I(x)$ of size $n$. The intersection
of the members of $I(x)$ is open. A chosen point $y$ in this intersection
has $I(x)\subseteq I(y)$, so these two finite sets of the same size
coincide and $x=y$. Thus the chosen points form a discrete subspace
and there are only finitely many.

Ranging over $n$, we get only countably many distinct finite sets $I(x)$.
Their union contains every nonempty member of $\mathcal B$, so
$\mathcal B$ is countable. The base is a countable union of such
families. $\blacksquare$
