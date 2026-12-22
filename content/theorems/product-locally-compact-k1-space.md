---
name: A product of a locally compact space and a $k_1$-space is a $k_1$-space
kind: transfer
operator: product
clauses:
  - [~arg1.locally-compact, ~arg2.k1-space, result.k1-space]
  - [~arg1.k1-space, ~arg2.locally-compact, result.k1-space]
status: lean
lean: TopologyByExample.CompactTests.coherent_prod
lean_proof: >-
  ⟨fun h k ↦ @TopologyByExample.CompactTests.coherent_prod X Y _ _ h k,
  fun h k ↦ @TopologyByExample.CompactTests.coherent_prod_right X Y _ _ h k⟩
---
## Statement

If one of the spaces $X$ and $Y$ is [locally compact](../properties/locally-compact.md) and the other is a
[$k_1$-space](../properties/k1-space.md), then the [product](../operators/product.md) $X\times Y$ is a $k_1$-space.

## Proof

Suppose that $X$ is locally compact and $Y$ is a $k_1$-space. Let $A\subseteq X\times Y$ be such that $A\cap K$ is
closed in $K$ for every compact set $K\subseteq X\times Y$, and let $(x,y)\notin A$. We find a neighbourhood of
$(x,y)$ that misses $A$.

*A compact neighbourhood of $x$.* The slice $\{u\in X:(u,y)\in A\}$ has closed trace on every compact subset of
$X$. It is closed, since $X$ is [weakly locally compact](locally-compact-implies-weakly-locally-compact.md) and so
[a $k_1$-space](weakly-locally-compact-implies-k1-space.md).
Choose a compact neighbourhood $L$ of $x$ that misses the slice.

*A neighbourhood of $y$.* Let $B$ be the set of all $v\in Y$ with $(u,v)\in A$ for some $u\in L$. If $K\subseteq Y$ is
compact, then $A\cap(L\times K)$ is closed in the compact space $L\times K$. Projection from $L\times K$ to $K$ is
a closed map, because $L$ is compact. So $B\cap K$ is closed in $K$. As $Y$ is a $k_1$-space, $B$ is closed, and
$y\notin B$ by the choice of $L$.

Thus $L\times(Y\setminus B)$ is a neighbourhood of $(x,y)$ that misses $A$. If instead $Y$ is locally compact and $X$
is a $k_1$-space, exchange the roles of $X$ and $Y$. $\blacksquare$
