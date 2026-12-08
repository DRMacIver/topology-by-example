---
name: "Countable stably compact spaces are second countable"
kind: implication
hypotheses: [countable, sober, compact, locally-compact, coherent]
conclusion: second-countable
status: lean
lean: TopologyByExample.secondCountableTopology_of_countable_of_stablyCompact
---
## Statement

Every [countable](../properties/countable.md) [sober](../properties/sober.md) [compact](../properties/compact.md) [locally compact](../properties/locally-compact.md) [coherent](../properties/coherent.md) space is [second countable](../properties/second-countable.md).

## Proof

The patch topology of a stably compact space is compact Hausdorff, and every countable compact Hausdorff space is second countable. Let $\mathcal{B}$ be a countable base for the patch topology, and let $\mathcal{B}'$ be the countable family of finite unions of sets in $\mathcal{B}$. For each pair $(B_1, B_2) \in \mathcal{B}' \times \mathcal{B}'$ admitting an open set $W$ of the original topology with $B_1 \subseteq W \subseteq B_2$, choose one such open set $W_{B_1, B_2}$. Given any original open set $U$ and $x \in U$, local compactness gives an open $V$ and compact saturated $K$ with $x \in V \subseteq K \subseteq U$. Because $V$ and $U$ are patch-open and $K$ is patch-closed (hence patch-compact), there exist $B_1, B_2 \in \mathcal{B}'$ with $x \in B_1 \subseteq V \subseteq K \subseteq B_2 \subseteq U$, so $x \in W_{B_1, B_2} \subseteq U$. Thus the countable family $\{W_{B_1, B_2}\}$ is a base for the original topology. $\blacksquare$
