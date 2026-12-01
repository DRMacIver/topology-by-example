---
value: true
status: lean
lean: instance
---
## Proof

Choose one member of the given open cover containing each point of the limit. We construct a point-finite open refinement from neighbourhood pieces assigned at the finite stages.

At $X_0=E_0$, assign the whole space to each apex, the whole row neighbourhood to each row point, and its singleton to each cell. This indexed family is point finite: a point belongs to at most the two apex pieces, its row piece and its own singleton. At every subsequent stage, use the row neighbourhoods and cell singletons within each fresh copy, omitting its apices. These pieces avoid the old space, are open in the attachment, and form a point-finite family across all fresh copies.

Extend every piece to the limit using apex tails. [Point finiteness is preserved](results/point-finite-extensions.md) for the pieces from each fixed stage. A point represented in $X_m$ belongs to no piece introduced after stage $m$, because those pieces avoid the preceding stage and the extension retains its traces. Thus the combined family of all extended pieces is point finite.

Intersect each extended piece with the cover member chosen for its assigned point. These intersections are open, refine the original cover and remain point finite. They cover the limit: every point has a representative either in the initial stage or as a non-apex point introduced at a later stage, and belongs to the piece assigned to that representative and its chosen cover member. $\blacksquare$
