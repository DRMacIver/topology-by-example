---
name: Regular P-spaces are pseudonormal
kind: implication
hypotheses:
- regular
- p-space
conclusion: pseudonormal
status: lean
lean: TopologyByExample.PseudonormalSpace.of_regular_pSpace
cross_ids:
  pi-base:
  - T000403
---
## Statement

Regular P-spaces are pseudonormal.

## Proof

Let $A,B$ be disjoint closed sets with $A$ countable. By regularity each $x\in A$ and $B$ have disjoint open neighbourhoods $U_x,V_x$, respectively. Then $\bigcup_{x\in A}U_x$ and $\bigcap_{x\in A}V_x$ are disjoint neighbourhoods of $A,B$. The latter is open by the P-space condition. $\blacksquare$
