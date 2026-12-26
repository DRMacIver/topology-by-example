---
name: Strict specialisation chains and the compact Hausdorff test
kind: general
concerns: {operators: [ray-resolution], properties: [k3-space]}
status: lean
lean: TopologyByExample.RaySpace.kThree_iff
---
## Statement

The [ray space](../operators/ray-resolution.md) $R(X)$ is a
[$k_3$-space](../properties/k3-space.md) if and only if there is
no infinite sequence $p_0<p_1<\cdots$ of strict specialisations
in $X$.

## Proof

*The absence of an ascending chain gives the compact Hausdorff
test.* Suppose $A$ meets each compact Hausdorff subspace in a
relatively closed subset. Fix $x=(p,t)$ outside $A$. A compact
interval around $t$ on the central ray shows that some open
interval about $t$ on that ray misses $A$.

If no common bound on the higher rays works, choose
$y_n=(q_n,t_n)\in A$ with $p<q_n$ and $0<t_n<1/(n+1)$.
Every nonempty set of labels has a maximal element, since otherwise
successive strict increases would give an infinite chain. Choose
a maximal label among the terms of the sequence, keep one occurrence
and repeat on the tail after that occurrence. In the resulting
subsequence no later label is strictly higher than an earlier one.

This subsequence converges to $x$. Each of its terms has a
neighbourhood missing a tail, by taking a central interval bounded
away from zero. Since the ray space is [$T_1$](ray-space-t1.md),
each term is isolated in the subspace consisting of $x$ and the
subsequence. This subspace is Hausdorff, as every term has an open
singleton with open complement. It is compact by convergence.
The test on this subspace forces $x\in A$, a contradiction. Thus
there is a common bound and the complement of $A$ is open.

*An ascending chain obstructs the test.* If $p_0<p_1<\cdots$, the
sequence $(p_n,1/(n+1))$ converges to each of its terms. The terms
are distinct, which is [impossible in a $k_3$-space](k3-limits-at-every-term.md).
$\blacksquare$
