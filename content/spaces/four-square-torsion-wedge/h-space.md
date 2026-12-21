---
value: false
status: lean
lean: TopologyByExample.CWFrame.Torsion.noH
---
Let $r$ collapse $Y$ onto $p$. Suppose the wedge has a multiplication $m$
with homotopy unit $e$. If $e$ belongs to $X$, let $j$ be the inclusion of
$X$ into the wedge. Otherwise $r(e)=p$. Choose a path in
[$Y$](../suspended-projective-plane/simply-connected.md) from $p$ to $e$.
By the homotopy extension property of the [CW pair](../four-square-suspension-wedge/cw-complex.md)
$(X,\{p\})$, deform the inclusion along this path to a map $j$ with $j(p)=e$.
The retraction collapses the path, so $rj$ is homotopic to the identity relative
to $p$. In either case $j(r(e))=e$ and the multiplication $r m(j\times j)$
has homotopy unit $r(e)$ with both unit homotopies fixing $r(e)$.
This contradicts the [absence of an H-space structure on $X$](../four-square-suspension-wedge/h-space.md). $\blacksquare$
