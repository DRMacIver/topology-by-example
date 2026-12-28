---
name: Countable metacompactness and a σ-point-finite base imply metacompactness
kind: implication
hypotheses: [countably-metacompact, sigma-point-finite-base]
conclusion: metacompact
status: lean
lean: TopologyByExample.HasSigmaPointFiniteBase.metacompact
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md) space with a
[σ-point-finite base](../properties/sigma-point-finite-base.md) is
[metacompact](../properties/metacompact.md).

## Proof

Write a base as a union of point-finite families $\mathcal B_n$.
Given an open cover, let $\mathcal C_n$ consist of the members of
$\mathcal B_n$ contained in some member of the cover. The sets
$\bigcup\mathcal C_n$ form a countable open cover. Take a
point-finite open refinement $\mathcal V$ of this cover.

For each $V\in\mathcal V$, choose $n$ with
$V\subseteq\bigcup\mathcal C_n$ and intersect $V$ with each
member of $\mathcal C_n$. These intersections cover $V$ and
refine the original cover. Each point lies in only finitely many
sets $V$, and for each such $V$ only finitely many members of
the chosen $\mathcal C_n$ contain the point. This gives the
required point-finite open refinement. $\blacksquare$
