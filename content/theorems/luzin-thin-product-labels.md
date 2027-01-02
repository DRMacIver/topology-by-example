---
name: 'An uncountable set meeting each product of proper subsets countably'
kind: general
axioms: [exists-luzin-set]
status: lean
lean: TopologyByExample.QuasiTwins.exists_thin
concerns:
  properties: [first-countable, scott, convergently-strongly-choquet]
---
## Statement

Assume the [existence of a Luzin set](../axioms/exists-luzin-set.md).
For $i\in\mathbb N$ take a discrete alphabet $E_i$ of size
$(i+2)^{i+1}+1$. There is an uncountable $A\subseteq\prod_i E_i$
for which $A\cap\prod_i T_i$ is countable whenever $T_i$ is
a proper subset of $E_i$ for every $i$.

## Proof

The product is a nonempty Polish space with no isolated points.
Indeed, any basic neighbourhood leaves all but finitely many
coordinates unrestricted. By the [transfer of Luzin sets](luzin-sets-crowded-polish.md)
take a Luzin set $A$ there. Each product $\prod_i T_i$ is closed as
an intersection of closed cylinders. It has empty interior, since
one may change an unrestricted coordinate to a letter outside the
corresponding $T_i$. Thus the product is nowhere dense and meets
$A$ in only countably many points. $\blacksquare$
