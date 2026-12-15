---
name: Noetherian well-filtered spaces are quasi-sober
kind: implication
hypotheses: [noetherian, well-filtered]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.noetherian_wellFiltered_quasiSober
---
## Statement

Every [Noetherian](../properties/noetherian.md) [well-filtered](../properties/well-filtered.md) space is [quasi-sober](../properties/quasi-sober.md).

## Proof

Let $S$ be a nonempty irreducible closed set. Every open set is compact in a Noetherian space, and open sets are saturated. The open sets meeting $S$ form a filtered family $\mathcal{K}$: it contains $X$, and if two open sets meet $S$ then so does their intersection, since $S$ is irreducible. Suppose $S$ has no generic point. Then for each $x \in S$ the closure of $\{x\}$ is a proper closed subset of $S$, so the open set $X \setminus \overline{\{x\}}$ meets $S$ and belongs to $\mathcal{K}$. Hence $\bigcap \mathcal{K}$ contains no point of $S$, so $\bigcap \mathcal{K} \subseteq X \setminus S$. By well-filteredness some member of $\mathcal{K}$ lies in $X \setminus S$, which is absurd since each member meets $S$. $\blacksquare$
