---
name: Fully T₄ spaces are normal
kind: implication
hypotheses: [fully-t4]
conclusion: normal
status: lean
lean: instance
---
## Statement

Fully T₄ spaces are normal.

## Proof

Let $A,B$ be disjoint closed sets. Refine the open cover $\{X\setminus A,X\setminus B\}$ by an open point-star refinement $\mathcal V$. Let $G$ be the union of its members meeting $A$, and $H$ the union of those meeting $B$. These are open neighbourhoods of $A$ and $B$. If $x$ belonged to both, its point-star would meet both $A$ and $B$, so it could lie in neither member of the original cover. Thus $G$ and $H$ are disjoint. $\blacksquare$
