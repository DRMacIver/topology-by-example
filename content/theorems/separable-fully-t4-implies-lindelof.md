---
name: Separable fully T₄ spaces are Lindelöf
kind: implication
hypotheses:
- separable
- fully-t4
conclusion: lindelof
status: lean
lean: TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
---
## Statement

Every [separable](../properties/separable.md) [fully T₄](../properties/fully-t4.md) space is [Lindelöf](../properties/lindelof.md).

## Proof

Let $D$ be countable and dense, and let $\mathcal U$ be an open cover. Choose an open point-star refinement $\mathcal V$.
For each $d\in D$, choose $U_d\in\mathcal U$ containing every member of $\mathcal V$ that contains $d$.
Given $x\in X$, choose $V\in\mathcal V$ with $x\in V$, and then $d\in D\cap V$. Since $V\subseteq U_d$, the countable family $\{U_d:d\in D\}$ covers $X$. $\blacksquare$
