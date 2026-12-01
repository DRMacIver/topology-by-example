---
name: Closed countably compact covers give countable metacompactness
kind: general
status: lean
lean: TopologyByExample.countablyMetacompactSpace_of_closed_countablyCompact_cover
references:
- source: nyikos-antidiamond-draft
  locator: p. 7, first listed basic fact
---
## Statement

Let $X$ be a space covered by a sequence $(F_n)_{n\in\mathbb N}$ of closed countably compact subsets. Then $X$ is countably metacompact.

## Proof

Given a countable open cover, choose a finite subfamily covering each $F_n$. From each open set selected at stage $n$, remove $\bigcup_{k<n}F_k$, a finite closed union. The remaining sets are open and refine the original cover. Every point is covered at the first stage at which it belongs to $F_n$. Once a point belongs to $F_n$, it appears only among sets from stages at most $n$, of which there are finitely many. The refinement is therefore point finite. $\blacksquare$
