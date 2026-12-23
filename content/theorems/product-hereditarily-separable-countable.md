---
name: Products of hereditarily separable and countable spaces
kind: transfer
operator: product
clauses:
  - [~arg1.hereditarily-separable, ~arg2.countable, result.hereditarily-separable]
exchange: true
status: lean
lean: TopologyByExample.CompactHausdorff.hereditarilySeparable_prod_countable
lean_proof: "fun _ _ ↦ TopologyByExample.CompactHausdorff.hereditarilySeparable_prod_countable"
---
## Statement

The [product](../operators/product.md) of a [hereditarily
separable](../properties/hereditarily-separable.md) space $X$ and a
[countable](../properties/countable.md) space $Y$ is hereditarily separable.

The same holds with the two factors exchanged.

## Proof

Let $S\subseteq X\times Y$. For $y\in Y$ the set $S\cap(X\times\{y\})$ is homeomorphic to a subspace
of $X$, so it has a countable dense subset $D_y$. The countable set $\bigcup_{y\in Y}D_y$ is dense
in $S$, because its closure contains every $S\cap(X\times\{y\})$.

Exchanging the two factors changes the product only by a homeomorphism, which gives the same for the
other order. $\blacksquare$
