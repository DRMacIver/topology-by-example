---
name: 'Meagre, σ-discrete and σ-closed-discrete subspaces agree in crowded $T_D$ nodec spaces'
kind: general
concerns:
  properties: [t-d, nodec, has-isolated-point, sigma-discrete, sigma-closed-discrete, baire]
status: lean
lean: TopologyByExample.RigidTraces.sigma_tests
---
## Statement

In a [nodec](../properties/nodec.md) [$T_D$](../properties/t-d.md)
space $X$ without [isolated points](../properties/has-isolated-point.md),
the following are equivalent for a subspace $Y$.

* $Y$ is meagre in $X$.
* $Y$ is [σ-closed-discrete](../properties/sigma-closed-discrete.md).
* $Y$ is [σ-discrete](../properties/sigma-discrete.md).

## Proof

Every nowhere dense subset and all of its subsets are closed.
Thus every meagre set is a countable union of closed discrete sets,
and each such union is σ-discrete.

Conversely, suppose $D$ is discrete and $x\in D$ lies in
$\operatorname{int}\overline D$. Choose an open $U$ meeting $D$
only in $x$ and contained in $\overline D$. Then $U$ lies in
$\overline{\{x\}}$. By $T_D$ there is an open $V$ with
$V\cap\overline{\{x\}}=\{x\}$. This makes $U\cap V=\{x\}$ open,
a contradiction. Thus $D$ misses the interior of its closure, which
must therefore be empty. $\blacksquare$
