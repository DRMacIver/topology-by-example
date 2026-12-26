---
name: Regular quasi-H-closed spaces are compact
kind: implication
hypotheses: [regular, quasi-h-closed]
conclusion: compact
status: lean
lean: TopologyByExample.QuasiHClosedSpace.compact
---
## Statement

Every [regular](../properties/regular.md) [quasi-H-closed](../properties/quasi-h-closed.md)
space is [compact](../properties/compact.md).

## Proof

Given an open cover of $X$, choose for each $x\in X$ a member $U_x$ containing $x$.
Regularity gives an open neighbourhood $V_x$ of $x$ with $\overline{V_x}\subseteq U_x$.
Choose a finite set $F\subseteq X$ with $X=\bigcup_{x\in F}\overline{V_x}$ by quasi-H-closedness.
The sets $U_x$ for $x\in F$ form a finite subcover. $\blacksquare$
