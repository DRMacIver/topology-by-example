---
name: Hereditary Lindelöfness with a countable network in one factor
kind: transfer
operator: product
clauses:
  - [~arg1.hereditarily-lindelof, ~arg2.countable-network, result.hereditarily-lindelof]
exchange: true
status: lean
lean: TopologyByExample.hereditarilyLindelof_prod_countableNetwork
lean_proof: >-
  fun _ _ ↦ TopologyByExample.hereditarilyLindelof_prod_countableNetwork
---
## Statement

If $X$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
and $Y$ has a [countable network](../properties/countable-network.md), the
[product](../operators/product.md) $X\times Y$ is hereditarily Lindelöf.

## Proof

Let $\mathcal N$ be a countable network in $Y$. Suppose the open
sets $U_i$ cover $S\subseteq X\times Y$. For $B\in\mathcal N$ put
$$
V_{B,i}=\operatorname{int}\{x\in X:\{x\}\times B\subseteq U_i\}.
$$
For each $B$ choose countably many indices $I_B$ so that the corresponding
$V_{B,i}$ cover their whole union over $i$. This is possible by hereditary
Lindelöfness of $X$.

Given $(x,y)\in S$, choose an open rectangle $A\times C$ containing
$(x,y)$ inside some $U_i$. Take $B\in\mathcal N$ with $y\in B\subseteq C$.
Now $x\in A\subseteq V_{B,i}$, so $x\in V_{B,j}$ for some $j\in I_B$.
It follows that $(x,y)\in U_j$. Thus the countable union of the $I_B$
indexes a subcover. $\blacksquare$
