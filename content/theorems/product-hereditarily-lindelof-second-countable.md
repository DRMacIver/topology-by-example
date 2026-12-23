---
name: Products of hereditarily Lindelöf and second countable spaces
kind: transfer
operator: product
clauses:
  - [~arg1.hereditarily-lindelof, ~arg2.second-countable, result.hereditarily-lindelof]
exchange: true
status: lean
lean: TopologyByExample.SatW1.hereditarilyLindelofSpace_prod_of_secondCountable
lean_proof: "fun _ _ ↦ TopologyByExample.SatW1.hereditarilyLindelofSpace_prod_of_secondCountable"
---
## Statement

The [product](../operators/product.md) of a [hereditarily
Lindelöf](../properties/hereditarily-lindelof.md) space $X$ and a [second
countable](../properties/second-countable.md) space $Y$ is hereditarily Lindelöf.

The same holds with the two factors exchanged.

## Proof

A space is hereditarily Lindelöf exactly when every family of open sets has a countable subfamily
with the same union. Let $\mathcal W$ be a family of open subsets of $X\times Y$, and let $\{B_i\}$
be a countable base of $Y$. For each $i$ let $\mathcal G_i$ be the family of open sets $G\subseteq
X$ for which $G\times B_i$ is contained in some member of $\mathcal W$. Choose a countable $\mathcal
H_i\subseteq\mathcal G_i$ with the same union as $\mathcal G_i$, and for each $G\in\mathcal H_i$ a
member $W_{i,G}$ of $\mathcal W$ containing $G\times B_i$.

These countably many members of $\mathcal W$ have the same union as $\mathcal W$. Indeed, if
$(x,y)\in W\in\mathcal W$, some product $G\times B_i\subseteq W$ of open sets contains $(x,y)$. Then
$G\in\mathcal G_i$, so $x$ lies in some $H\in\mathcal H_i$, and $(x,y)\in H\times B_i\subseteq
W_{i,H}$.

Exchanging the two factors changes the product only by a homeomorphism, which gives the same for the
other order. $\blacksquare$
