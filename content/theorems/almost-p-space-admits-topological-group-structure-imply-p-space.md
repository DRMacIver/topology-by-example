---
name: Almost P topological groups are P-spaces
kind: implication
hypotheses: [almost-p-space, admits-topological-group-structure]
conclusion: p-space
status: lean
lean: TopologyByExample.AlmostPSpace.pSpace_of_group
---
## Statement

Every [almost P-space](../properties/almost-p-space.md) admitting a
[compatible topological group structure](../properties/admits-topological-group-structure.md)
is a [P-space](../properties/p-space.md).

## Proof

Suppose $x\in A=\bigcap_{n\in\mathbb N} U_n$, where each $U_n$ is open.
Choose open identity neighbourhoods $V_n$ with
$V_nV_n^{-1}x\subseteq U_n$, using continuity of $(y,z)\mapsto yz^{-1}x$.

The intersection $V=\bigcap_n V_n$ contains the identity and hence
has an interior point $p$. For $y$ in a neighbourhood of $x$ we have
$yx^{-1}p\in V$, so $y=(yx^{-1}p)p^{-1}x\in A$. Thus $A$ is open. $\blacksquare$
