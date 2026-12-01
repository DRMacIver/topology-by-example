---
name: Hausdorff Lindelöf P-spaces are regular
kind: implication
status: lean
lean: TopologyByExample.PSpace.regularSpace_of_lindelofSpace
references:
- source: misra-1972
  locator: Proof of Proposition 4.2(b)
hypotheses:
- p-space
- t2
- lindelof
conclusion: regular
---
## Statement

Every Hausdorff Lindelöf P-space is regular.

## Proof

Let $O$ be an open neighbourhood of $x$. For each $y\notin O$, choose disjoint open neighbourhoods $U_y$ of $x$ and $V_y$ of $y$. The closed set $X\setminus O$ is Lindelöf, so countably many of the sets $V_y$ cover it. Let $W$ be the intersection of the corresponding $U_y$ and $D$ the union of those $V_y$. Then $W$ is open and $x\in W\subseteq X\setminus D\subseteq O$. Since $X\setminus D$ is closed, it contains $\overline W$. This proves regularity. $\blacksquare$
