---
value: false
status: lean
lean: TopologyByExample.CWFrame.TorsionOscillation.noH
---
Let $r$ collapse $C$ to $p$. Suppose the wedge has a multiplication $m$
with homotopy unit $e$. If $e$ lies in $X$, its inclusion $j$ satisfies
$j(r(e))=e$ and $rj$ is the identity. Otherwise $r(e)=p$, and a
[path in $C$](../oscillating-cylinder/contractible.md) joins $p$ to $e$.
Extend this path to a homotopy of the inclusion by the homotopy extension
property of the [CW pair](../four-square-torsion-wedge/cw-complex.md) $(X,\{p\})$.
Its final map $j$ sends $p$ to $e$. Composing the homotopy with $r$ shows
that $rj$ is homotopic to the identity relative to $p$.
In either case $r m(j\times j)$ has homotopy unit $r(e)$, with both unit
homotopies fixing $r(e)$. This contradicts the
[absence of an H-space structure on $X$](../four-square-torsion-wedge/h-space.md). $\blacksquare$
