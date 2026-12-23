---
name: Factors of a strongly Choquet product
kind: transfer
operator: product
clauses:
  - [~result.strongly-choquet, arg1.strongly-choquet]
  - [~result.strongly-choquet, arg2.strongly-choquet]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CompactProduct.stronglyChoquet_factors
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.CompactProduct.stronglyChoquet_factors h).1,
  fun h ↦ (TopologyByExample.CompactProduct.stronglyChoquet_factors h).2⟩
---
## Statement

If $X$ and $Y$ are nonempty and the [product](../operators/product.md) $X\times Y$ is
[strongly Choquet](../properties/strongly-choquet.md), then $X$ and $Y$ are strongly Choquet.

## Proof

By symmetry it suffices to consider $X$. As $Y$ is nonempty, we can fix $y\in Y$. Fix also a winning strategy for the second
player on $X\times Y$. The second player plays on $X$ as follows. When the first player marks $x$ in an open set $U$, consider the move on $X\times Y$ that
marks $(x,y)$ in $(U\times Y)\cap W$, where $W$ is the last reply of the strategy (and $W=X\times Y$ in the first round). If the
strategy replies with $W'$, the second player answers on $X$ with $\{x':(x',y)\in W'\}$. This is an open neighbourhood of $x$
contained in $U$. The next point marked by the first player lies in it, so the next move on $X\times Y$ is legal.

The strategy ensures that some $(x^*,y^*)$ lies in all the sets played on $X\times Y$. Then $x^*$ lies in all the sets played
by the first player on $X$. $\blacksquare$
