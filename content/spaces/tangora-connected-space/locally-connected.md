---
value: false
status: lean
lean: TopologyByExample.Tangora.not_locallyConnectedSpace
---
## Proof

Fix $a \in A$. The set $A$ is open in Tangora's topology and contains $a$. Suppose $V \subseteq A$ is a connected open neighbourhood of $a$ in Tangora's topology. Because Tangora's topology refines the Euclidean topology, $V$ is also connected in the Euclidean topology on $\mathbb{R}$. Any connected subset of the Euclidean real line with two distinct points contains the uncountable closed interval between them, whereas $V \subseteq A$ is countable; hence $V = \{a\}$. However, $\{a\}$ is not open in Tangora's topology, because every basic open neighbourhood $J \cap A$ of $a$ contains infinitely many dyadic rationals. Thus $a$ has no connected open neighbourhood contained in $A$, so the space is not locally connected. $\blacksquare$
