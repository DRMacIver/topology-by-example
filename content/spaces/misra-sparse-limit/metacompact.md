---
value: true
status: lean
lean: instance
---
## Proof

At the initial stage use a neighbourhood piece for each point: the whole space at either apex, the full row neighbourhood at a row point, and a singleton at a cell. At every later stage use the row neighbourhoods and cell singletons inside each newly attached copy, omitting its apices. These are open patches, and each point belongs to only finitely many pieces born at a fixed stage.

Extend each piece to the limit by compatible apex tails. This preserves point finiteness for each fixed birth stage. A piece born after stage $m$ avoids $j_m(X_m)$, so a point represented at stage $m$ meets pieces from only finitely many birth stages. The entire indexed family is therefore point finite. Every point is the centre of a piece containing it.

Given an open cover, intersect each extended piece with a cover member containing its centre. These intersections still cover the space, remain point finite, and refine the cover. $\blacksquare$
