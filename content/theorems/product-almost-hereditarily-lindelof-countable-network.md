---
name: "An almost hereditarily Lindelöf factor and a countable network"
kind: transfer
operator: product
lean_universe: shared
clauses:
  - [~arg1.almost-hereditarily-lindelof, ~arg2.countable-network, result.almost-hereditarily-lindelof]
exchange: true
status: lean
lean: TopologyByExample.AlmostHereditarilyLindelof.prod
lean_proof: "by intro h hy; have := hy; exact TopologyByExample.AlmostHereditarilyLindelof.prod (Y := Y) h"
---
## Statement

If $X$ is [almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md) and $Y$ has [a countable network](../properties/countable-network.md), their [product](../operators/product.md) is almost hereditarily Lindelöf.
The same holds with the factors exchanged.

## Proof

Let $\mathcal N$ be a countable network in $Y$. For each $N\in\mathcal N$
and each member $U$ of the given family form the largest open $V_N(U)$
with $V_N(U)\times N\subseteq U$. For fixed $N$ choose countably many
$U$ so that the closures of the corresponding $V_N(U)$ cover the union
of all these horizontal sets. Keep these choices for every $N$.

If $(x,y)$ lies in a given $U$, a basic rectangle about $(x,y)$ inside
$U$ yields $N$ containing $y$ with $x\in V_N(U)$. Hence $x$ belongs
to the closure of some selected $V_N(W)$, and $(x,y)$ belongs to
$\overline W$. $\blacksquare$
