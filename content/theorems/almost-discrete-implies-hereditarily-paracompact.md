---
name: Every almost discrete space is hereditarily paracompact
kind: implication
hypotheses: [almost-discrete]
conclusion: hereditarily-paracompact
status: lean
lean: TopologyByExample.SizeTwoGapResolutions.hereditarilyParacompactSpace_of_almostDiscrete
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space is [hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

Every subspace $S$ has at most one non-isolated point $p$. Given an open cover $\mathcal{U}$ of $S$, if $p \in S$ choose one $U_0 \in \mathcal{U}$ containing $p$; then $\{U_0\} \cup \{\{x\} : x \in S \setminus U_0\}$ is a pairwise disjoint (hence locally finite) open refinement of $\mathcal{U}$. If $p \notin S$, then $S$ is discrete and the singletons form a locally finite open refinement. $\blacksquare$
