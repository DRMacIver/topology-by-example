---
name: 'Detecting disconnected interior by rational homology'
status: lean
lean: TopologyByExample.countable_rat_firstHomology_juliaSet_iff
order: 10
when: [locally-connected]
---
## Statement

For a locally connected $J_c$, the group $H_1(J_c;\mathbb Q)$ is
countable if and only if $\operatorname{int}K_c$ is empty or connected.

## Proof

For empty interior $J_c=K_c$ is [contractible](../values/contractible.md)
and this group vanishes. For nonempty connected interior $J_c$ is a
[circle](circle.md) and the group is $\mathbb Q$. The
[winding number and small loop argument](groups.md) gives uncountability
in the remaining case. $\blacksquare$
