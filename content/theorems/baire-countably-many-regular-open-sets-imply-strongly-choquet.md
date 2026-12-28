---
name: Baire spaces with countably many regular open sets are strongly Choquet
kind: implication
hypotheses: [baire, countably-many-regular-open-sets]
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.stronglyChoquet_of_baire
---
## Statement

Every [Baire](../properties/baire.md) space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [strongly Choquet](../properties/strongly-choquet.md).

## Proof

The second player can simply repeat the marked open set.
Indeed, let $(U_n)_{n\in\mathbb N}$ be any decreasing sequence of
nonempty open sets. The regular open algebra is
[finite](finite-regular-open-algebra.md), so one nonempty regular
open set $V$ occurs infinitely often among
$\operatorname{int}\overline{U_n}$. Hence $V\subseteq\overline{U_n}$
for every $n$.

The boundaries of the $U_n$ are closed with empty interior.
By the Baire property some point of $V$ avoids them all.
That point lies in every $U_n$. $\blacksquare$
