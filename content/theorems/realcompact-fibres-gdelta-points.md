---
name: Realcompact fibres over a realcompact space with Gδ points
kind: general
concerns: {properties: [realcompact, normal-hausdorff, gdelta-points]}
status: lean
lean: TopologyByExample.RudinDiagonal.realcompact_iff_fibres
references:
  - {source: isiwata-1967-mappings, locator: "Theorem 5.4, p. 466", note: "The analogous criterion for closed maps, without the condition on points."}
---
## Statement

Let $X$ be [normal Hausdorff](../properties/normal-hausdorff.md)
and $Y$ [realcompact](../properties/realcompact.md) with
[$G_\delta$ points](../properties/gdelta-points.md). For a continuous
map $f:X\to Y$, the space $X$ is realcompact if and only if each fibre
$f^{-1}(y)$ is realcompact.

## Proof

*If $X$ is realcompact.* Every fibre is closed since $Y$ is Hausdorff.
Apply [heredity to closed subspaces](realcompact-closed-subspaces.md).

*If each fibre is realcompact.* Write $e:X\to\mathbb R^{C(X,\mathbb R)}$
for the [evaluation embedding](realcompact-evaluation-criterion.md).
For any fibre $S$ the set $e(S)$ is closed in this product. Indeed,
by the Tietze extension theorem every continuous real function on $S$
extends over $X$. Choose one such extension per function. Projection
to the chosen coordinates sends $e|_S$ to the evaluation embedding of
$S$, whose image is closed. The remaining coordinates give the graph
of a continuous map on this closed image, so the graph is closed.

Let $\mathcal F$ be an ultrafilter on $X$ along which every continuous
real function has a finite limit. Then $e$ tends to some $z$ in its
target product. Also $f$ tends to some $y\in Y$, by applying the same
coordinate argument to the closed evaluation image of $Y$. Put
$S=f^{-1}(y)$.

Choose a continuous $p:Y\to\mathbb R^{\mathbb N}$ with $p^{-1}(0)=\{y\}$.
Indeed, write $\{y\}$ as a countable intersection of open neighbourhoods,
including $Y$ and repeating terms as needed. For each neighbourhood
use complete regularity of $Y$ to choose a coordinate equal to zero at
$y$ and one outside that neighbourhood.

If $z\notin e(S)$, complete regularity of the target product gives a
continuous $g$ equal to zero at $z$ and one on $e(S)$. Then
$(p\circ f,g\circ e)$ tends along $\mathcal F$ to $(0,0)$ but never
takes that value. The reciprocal of the distance to $(0,0)$ in a
compatible metric is a continuous real function with no finite limit
along $\mathcal F$, a contradiction. Thus $z=e(x)$ for some $x\in S$,
and $\mathcal F$ converges to $x$. The
[ultrafilter criterion](real-ultrafilter-criterion.md) gives realcompactness. $\blacksquare$
