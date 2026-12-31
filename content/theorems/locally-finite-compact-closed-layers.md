---
name: Locally finite families of compact closed sets
kind: general
concerns: {properties: [compact, submetacompact]}
status: lean
lean: TopologyByExample.submetacompact_of_closed_compact_cover
---
## Statement

If a space is covered by countably many locally finite families of sets
that are both compact and closed, it is [submetacompact](../properties/submetacompact.md).

## Proof

Fix an open cover and one of the families $\mathcal K$. For each
$K\in\mathcal K$ choose a finite subfamily of the cover covering $K$.
Label each point $y$ by a member of the cover containing it. Whenever
$y$ belongs to some $K$, choose the label from the finite subfamily
for one such $K$.

From the label of $y$ remove every member of $\mathcal K$ missing $y$.
Their union is closed by local finiteness, so this leaves an open
neighbourhood of $y$. Take the union of the neighbourhoods with each
given label to obtain an open refinement.

At $x\in K$, every neighbourhood in this construction containing $x$
comes from some $y\in K$. Its label therefore comes from a finite
subfamily chosen for a member of $\mathcal K$ meeting $K$. Only
finitely many members meet $K$, by compactness and local finiteness.
Thus only finitely many of the unions contain $x$. Doing this for
each family gives the required sequence of refinements. $\blacksquare$
