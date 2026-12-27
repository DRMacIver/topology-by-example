---
name: "Regular open sets control covers by closures"
kind: implication
hypotheses: [countably-many-regular-open-sets]
conclusion: almost-hereditarily-lindelof
status: lean
lean: TopologyByExample.Cardinals.almostHereditarilyLindelof_of_countablyManyRegularOpenSets
---
## Statement

A space with [countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md).

## Proof

For each open set $U$ in the family form the regular open set
$R(U)=\operatorname{int}\overline U$. Since
$U\subseteq R(U)\subseteq\overline U$, two members with the same
regularization have the same closure. Select one member for each
distinct regularization. The selected family is countable and its
closures cover the original union. $\blacksquare$
