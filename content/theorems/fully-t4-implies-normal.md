---
name: Fully T₄ spaces are normal
kind: implication
hypotheses: [fully-t4]
conclusion: normal
status: lean
lean: instance
---
## Statement

Every [fully T₄](../properties/fully-t4.md) space is [normal](../properties/normal.md).

## Proof

Let $A$ and $B$ be disjoint closed subsets of $X$. By the
[point-star form of full T₄](../properties/fully-t4.md), the open cover
$\{X \setminus A, X \setminus B\}$ admits an open point-star refinement
$\mathcal{V}$. Let $G$ be the union of all members of $\mathcal{V}$ meeting
$A$, and let $H$ be the union of those meeting $B$. Because $\mathcal{V}$
covers $X$, $G$ and $H$ are open neighbourhoods of $A$ and $B$. If a point $x$
belonged to $G \cap H$, then the point-star of $x$ in $\mathcal{V}$ would meet
both $A$ and $B$, so it could lie in neither $X \setminus A$ nor
$X \setminus B$, a contradiction. Thus $G$ and $H$ are disjoint. $\blacksquare$
