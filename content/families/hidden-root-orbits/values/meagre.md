---
property: second-category
when: [no-maximal]
value: false
status: lean
lean: TopologyByExample.HiddenValues.Swap.isMeagre_univ
lean_proof: "not_not_intro TopologyByExample.HiddenValues.Swap.isMeagre_univ"
---
By the [third property](../index.md) the labels have dense layers. Since $P$ is countable and has no maximal element, the set $X$ with the layered topology is [a union of countably many nowhere dense sets](../../../theorems/layered-topology-meagre.md) $N_n$. We may assume that they are closed. Let $M_n$ be the set of all orbits that meet $N_n$. These sets cover the space of orbits. Every nonempty open set of orbits contains $G^*$ for some nonempty set $G$ that is open in the layered topology. The set $G\setminus N_n$ is open and not empty. So $(G\setminus N_n)^*$ is a nonempty open set of orbits, by the [third property](../index.md), and it is disjoint from $M_n$. Hence $M_n$ is nowhere dense. $\blacksquare$
