---
name: Normal paracompact spaces are shrinking
kind: implication
hypotheses: [normal, paracompact]
conclusion: shrinking
status: lean
lean: TopologyByExample.shrinking_of_normal_paracompact
---
## Statement

Normal paracompact spaces are shrinking.

## Proof

Take a locally finite open refinement $\mathcal V$. By the shrinking lemma for point-finite open covers of normal spaces, choose an open cover $(W_V)_{V\in\mathcal V}$ with $\overline{W_V}\subseteq V$. For each original set $U$, take the union of the $W_V$ with $V\subseteq U$. These unions cover the space, and each has closure contained in the corresponding $U$ since closure commutes with locally finite unions. $\blacksquare$
