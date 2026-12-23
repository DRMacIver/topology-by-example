---
name: Products of pseudoradial spaces with Alexandrov spaces
kind: transfer
operator: product
clauses:
  - [~arg1.pseudoradial, ~arg2.alexandrov, result.pseudoradial]
exchange: true
status: lean
lean: TopologyByExample.RadialMore.pseudo_prod_alexandrov
lean_proof: "fun _ _ ↦ TopologyByExample.RadialMore.pseudo_prod_alexandrov"
---
## Statement

The [product](../operators/product.md) of a [pseudoradial](../properties/pseudoradial.md)
space and an [Alexandrov](../properties/alexandrov.md) space is pseudoradial.

The same holds with the two factors exchanged.

## Proof

Let $X$ be pseudoradial and $Y$ Alexandrov. Suppose $A\subseteq X\times Y$
contains all limits of transfinite sequences in $A$. For each $y\in Y$ the section
$A_y=\{x:(x,y)\in A\}$ has the same property, since we can hold the second
coordinate constant. Thus $A_y$ is closed.

Take $(x,y)\notin A$ and let $N_y$ be the least open neighbourhood of $y$.
Then $(X\setminus A_y)\times N_y$ is an open neighbourhood of $(x,y)$
disjoint from $A$. Indeed, if $(a,b)\in A$ with $b\in N_y$, the constant
sequence at $(a,b)$ converges to $(a,y)$, so $a\in A_y$. Hence $A$ is closed.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
