---
name: Hausdorff Lindelöf P-spaces are normal
kind: implication
status: lean
lean: TopologyByExample.PSpace.normalSpace_of_lindelofSpace
references:
- source: misra-1972
  locator: Proposition 4.2(b)
hypotheses:
- p-space
- t2
- lindelof
conclusion: normal
---
## Statement

Every Hausdorff Lindelöf P-space is normal.

## Proof

The space is [regular](p-space-lindelof-regular.md). A regular Lindelöf space is normal: given disjoint closed sets $A,B$, take countable open covers $U_n$ of $A$ and $V_n$ of $B$ whose closures avoid $B$ and $A$, respectively. The unions of $U_n\setminus\bigcup_{k\le n}\overline{V_k}$ and $V_n\setminus\bigcup_{k\le n}\overline{U_k}$ are disjoint open neighbourhoods of $A$ and $B$. $\blacksquare$
