---
name: A path connected space times a large indiscrete space is injectively path connected
kind: transfer
operator: product
clauses:
  - [~arg1.path-connected, ~arg2.indiscrete, arg2.cardinality-less-than-c, result.injectively-path-connected]
status: lean
lean: TopologyByExample.injectivelyPathConnectedSpace_prod_indiscrete_of_not_small
lean_proof: |
  fun _ _ ↦ by
    by_cases h : Cardinal.mk Y < Cardinal.continuum
    · exact Or.inl h
    · exact Or.inr (TopologyByExample.injectivelyPathConnectedSpace_prod_indiscrete_of_not_small h)
---
## Statement

If $X$ is [path connected](../properties/path-connected.md) and $Y$ is
[indiscrete](../properties/indiscrete.md) with cardinality at least the continuum,
then $X\times Y$ is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Take distinct points $(x,i)$ and $(y,j)$ of $X\times Y$, and choose a path
$p:[0,1]\to X$ from $x$ to $y$. Choose an injection $e:\mathbb{R}\to Y$.
There are at most two real numbers whose images under $e$ belong to $\{i,j\}$,
so some interval $[a,a+1]$ has image disjoint from $\{i,j\}$.

Define $q:[0,1]\to Y$ by $q(0)=i$, $q(1)=j$ and $q(t)=e(a+t)$ for
$0<t<1$. Every map into an indiscrete space is continuous. Therefore
$t\mapsto(p(t),q(t))$ is a path between the prescribed product endpoints.
The interior labels are distinct and avoid both endpoint labels, so any
collision between different parameters would have to be between $0$ and $1$.
The prescribed product endpoints are distinct, which excludes that collision.
Thus the product path is injective. $\blacksquare$
