---
property: second-category
value: false
status: lean
lean: TopologyByExample.MetacompactRefinement.isMeagre_univ
lean_proof: "not_not.2 (TopologyByExample.MetacompactRefinement.isMeagre_univ X)"
---
Let $E_n=\{y\in X:|f(y)|\le n\}$. Choose different points $x_0,\dots,x_n\in X$. If $y\in E_n$, then $f(y)$ does not contain all these points, so $y\in A_{x_0}\cup\dots\cup A_{x_n}$. Hence $E_n\in\mathcal M$. We have $\bigcup_nE_n=X$. So [the refinement is meagre in itself](../../../theorems/maximal-codense-refinement-properties.md). $\blacksquare$
