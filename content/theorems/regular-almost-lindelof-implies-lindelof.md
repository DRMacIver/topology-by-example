---
name: Regular almost Lindelöf spaces are Lindelöf
kind: implication
hypotheses: [regular, almost-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.AlmostLindelofSpace.lindelof
---
## Statement

Every [regular](../properties/regular.md) [almost Lindelöf](../properties/almost-lindelof.md)
space is [Lindelöf](../properties/lindelof.md).

## Proof

Let $\mathcal U$ be an open cover of $X$. For each $x\in X$ choose $U_x\in\mathcal U$ containing $x$.
By regularity there is an open neighbourhood $V_x$ of $x$ with $\overline{V_x}\subseteq U_x$.
Since $X$ is almost Lindelöf, there is a countable set $A\subseteq X$ with
$X=\bigcup_{x\in A}\overline{V_x}$. The sets $U_x$ for $x\in A$ cover $X$. $\blacksquare$
