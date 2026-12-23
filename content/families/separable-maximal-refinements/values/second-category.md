---
property: second-category
value: false
status: lean
lean: TopologyByExample.SeparableRefinement.isMeagre_univ
lean_proof: "not_not.2 (TopologyByExample.SeparableRefinement.isMeagre_univ X)"
---
Let $D=\{d_0,d_1,\dots\}$, and let $E_n=(X\setminus D)\cup\{d_0,\dots,d_n\}$. Finite sets are in $\mathcal M$, so $E_n\in\mathcal M$. We have $E_0\subseteq E_1\subseteq\cdots$ and $\bigcup_nE_n=X$. So [the refinement is meagre in itself](../../../theorems/maximal-codense-refinement-properties.md). $\blacksquare$
