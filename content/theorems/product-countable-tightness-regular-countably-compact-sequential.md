---
name: 'Countable tightness with a sequential factor and a regular countably compact factor'
kind: transfer
operator: product
clauses:
  - [~arg1.regular, ~arg1.countably-compact, ~arg1.countable-tightness, ~arg2.sequential, result.countable-tightness]
exchange: true
status: lean
lean: TopologyByExample.Alpha.CompactProducts.tight_seq
lean_proof: >-
  fun _ _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.tight_seq
---
## Statement

The [product](../operators/product.md) of a
[regular](../properties/regular.md)
[countably compact](../properties/countably-compact.md) space of
[countable tightness](../properties/countable-tightness.md)
with a [sequential](../properties/sequential.md) space has countable
tightness.

## Proof

Let the factors be $X,Y$ in that order. By the
[countably closed set criterion](countable-tightness-cluster-product-test.md)
it suffices to show that a set $A\subseteq X\times Y$ containing
the closure of each of its countable subsets is closed.
Its section at each $y\in Y$ is closed by countable tightness of $X$.

For closed $F\subseteq X$ let $P(F)=\pi_Y(A\cap(F\times Y))$.
If $y_n\in P(F)$ tend to $y$, lift them to $(x_n,y_n)\in A$
with $x_n\in F$. By countable compactness $(x_n)$ has a cluster
point $z$ in $F$. Then $(z,y)$ belongs to the closure of the
countable set of lifts, hence belongs to $A$. This shows $P(F)$
is sequentially closed and hence closed.

For $(x,y)\notin A$ choose a closed neighbourhood $F$ of $x$
missing the section at $y$. Then $F\times(Y\setminus P(F))$
is a neighbourhood of $(x,y)$ missing $A$. $\blacksquare$
