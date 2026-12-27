---
property: h-space
value: false
status: lean
lean: TopologyByExample.AsphericalWedges.noH
lean_proof: "TopologyByExample.AsphericalWedges.noH m o"
---
Let $r:Z\to A$ collapse everything else to $p$. Suppose $Z$ has an
H-space multiplication $m$ with homotopy unit $e$. When $e\in A$,
take $j:A\to Z$ to be the inclusion. Otherwise choose a
[path](connected.md) from $p$ to $e$ within the summand containing
$e$. By homotopy extension for the [CW pair](cw.md) $(A,\{p\})$,
deform the inclusion along the path to obtain $j$. As $r$ collapses
this path, $rj$ is homotopic to the identity relative to $p$.

In either case $j(r(e))=e$, and $rj$ is homotopic to the identity
relative to $r(e)$. The multiplication $r m(j\times j)$ would have
homotopy unit $r(e)$. Indeed, the unit homotopies for $m$ descend to
homotopies of the two translations to $rj$, fixing $r(e)$ throughout.

But $A$ has [Euler characteristic eight](euler.md), so it is
noncontractible. Every noncontractible compact connected CW H-space
has [Euler characteristic zero](../../../theorems/cw-compact-connected-h-space-not-contractible-implies-euler-zero.md). $\blacksquare$
