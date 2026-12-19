---
name: Submetacompact $G_\delta$ spaces are subparacompact
kind: implication
hypotheses: [gdelta-space, submetacompact]
conclusion: subparacompact
status: lean
lean: TopologyByExample.Refinements.subpara_of_gDelta_submeta
---
## Statement

Every [submetacompact](../properties/submetacompact.md)
[$G_\delta$ space](../properties/gdelta-space.md) is
[subparacompact](../properties/subparacompact.md).

## Proof

Given an open cover, choose a sequence of open covers refining it so that
each point belongs to only finitely many members at some stage. For each
cover $\mathcal V$ in the sequence and each positive integer $k$, let
$\mathcal A$ consist of the intersections of $k$ distinct members of
$\mathcal V$. Write $X\setminus\bigcup\mathcal A=\bigcap_m D_m$ with
each $D_m$ open. For each $m$ form the open refinement
$$\mathcal A\cup\{V\cap D_m:V\in\mathcal V\}.$$
It covers $X$ since the points missed by $\mathcal A$ belong to every $D_m$.

If $x$ belongs to exactly $k$ members of $\mathcal V$, their intersection
is the unique member of $\mathcal A$ containing $x$. Choose $m$ with
$x\notin D_m$. Then the new cover has order one at $x$. There are only
countably many choices of stage, $k$ and $m$, and they account for every
point. $\blacksquare$
