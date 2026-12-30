---
name: Hyperconnected Lindelöf Baire spaces are strongly star-compact
kind: implication
hypotheses: [baire, hyperconnected, lindelof]
conclusion: strongly-star-compact
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.of_baire_hyperconnected_lindelof
---
## Statement

Every [Baire](../properties/baire.md) space $X$ that is
[hyperconnected](../properties/hyperconnected.md) and
[Lindelöf](../properties/lindelof.md) is
[strongly star-compact](../properties/strongly-star-compact.md).

## Proof

If $X$ is empty, the empty set has full star in every cover.
Otherwise let $\mathcal U$ be an open cover of $X$ and take a
countable subcover $\mathcal V$, discarding any empty members.
Every member of $\mathcal V$ is dense by hyperconnectedness.
The Baire property makes $\bigcap\mathcal V$ dense, so it contains
a point $p$. Every member of $\mathcal V$ meets $\{p\}$, hence
$\operatorname{St}(\{p\},\mathcal U)=X$. $\blacksquare$
