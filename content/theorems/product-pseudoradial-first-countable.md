---
name: Pseudoradial products with first countable spaces
kind: transfer
operator: product
clauses:
  - [~arg1.regular, ~arg1.sequentially-compact, ~arg1.pseudoradial, ~arg2.first-countable, result.pseudoradial]
exchange: true
status: lean
lean: TopologyByExample.PinchedStrip.pseudo_prod
lean_proof: "fun _ _ _ _ ↦ TopologyByExample.PinchedStrip.pseudo_prod"
---
## Statement

Let $X$ be [regular](../properties/regular.md), [sequentially
compact](../properties/sequentially-compact.md) and [pseudoradial](../properties/pseudoradial.md),
and let $Y$ be [first countable](../properties/first-countable.md). Then the
[product](../operators/product.md) $X\times Y$ is pseudoradial.

The same holds with the two factors exchanged.

## Proof

Let $A\subseteq X\times Y$ be radially closed and let $(x,y)\in\overline A$. The section $A_y=\{z\in
X:(z,y)\in A\}$ is radially closed in $X$, because a transfinite sequence in $A_y$ converging to $z$
gives one in $A$ converging to $(z,y)$. So $A_y$ is closed, and it is enough to show that every
neighbourhood $U$ of $x$ meets $A_y$.

Let $F\subseteq U$ be a closed neighbourhood of $x$. Let $V_0\supseteq V_1\supseteq\cdots$ be a
neighbourhood base at $y$. Since $(x,y)\in\overline A$, there are points $(z_n,w_n)\in A$ with
$z_n\in F$ and $w_n\in V_n$. Then $w_n\to y$. By sequential compactness a subsequence of $(z_n)$
converges to some $z\in X$, and $z\in F$. The corresponding points of $A$ converge to $(z,y)$. As
$A$ is radially closed, $(z,y)\in A$. So $z\in A_y\cap U$.

Exchanging the two factors changes the product only by a homeomorphism, which gives the same for the
other order. $\blacksquare$
