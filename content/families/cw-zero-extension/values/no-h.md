---
property: h-space
value: false
status: lean
lean: TopologyByExample.CWZeroExtension.noH
lean_proof: "TopologyByExample.CWZeroExtension.noH m s o"
---
Let $r:Z\to X$ collapse the other summands. Suppose $m$ is a multiplication
on $Z$ with homotopy unit $e$. If $e\in X$, let $j$ be the inclusion
$X\to Z$. Otherwise $r(e)=p$. Choose a [path](connected.md) from $p$ to
$e$ in the summand containing $e$. The homotopy extension property for
the [CW pair](cw.md) $(X,\{p\})$ deforms the inclusion along this path
to a map $j$ with $j(p)=e$. Since $r$ collapses the path, $rj$ is homotopic
to the identity relative to $p$.

In either case $j(r(e))=e$. The multiplication $r m(j\times j)$ has
homotopy unit $r(e)$, since the original unit homotopies followed by
$r$ reduce both translations to $rj$ and fix $r(e)$ at the unit.
This contradicts the absence of an H-space structure on
[$F$](../../../spaces/four-square-suspension-wedge/h-space.md) or
[$F\vee T$](../../../spaces/four-square-torsion-wedge/h-space.md). $\blacksquare$
