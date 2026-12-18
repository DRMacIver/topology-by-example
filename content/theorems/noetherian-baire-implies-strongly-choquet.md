---
name: Noetherian Baire spaces are strongly Choquet
kind: implication
hypotheses: [noetherian, baire]
conclusion: strongly-choquet
axioms: []
status: lean
lean: TopologyByExample.StronglyChoquetSpace.noetherian_baire
---
## Statement

Every [Noetherian](../properties/noetherian.md)
[Baire](../properties/baire.md) space is
[strongly Choquet](../properties/strongly-choquet.md).

## Proof

The second player can always return the open set just played. To see why,
let $U_0 \supseteq U_1 \supseteq \cdots$ be the nonempty open sets chosen
by the first player. Their closures form a decreasing sequence of closed
sets. Since the space is Noetherian, this sequence stabilizes at some
$\overline{U_m}$. Thus $U_m$ lies in every $\overline{U_n}$.

For each $n$, the set $D_n = U_n \cup (X \setminus \overline{U_n})$ is open
and dense. Indeed, its closure contains both $\overline{U_n}$ and the
complement of $\overline{U_n}$. Since $X$ is Baire, some point of $U_m$
belongs to every $D_n$. This point lies in every $\overline{U_n}$, so it
must lie in every $U_n$. $\blacksquare$
