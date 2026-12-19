---
value: false
status: lean
lean: TopologyByExample.HSpaceTransferGadgets.CSP2Paired.hspace
---
Let $X=\Sigma\mathbb{RP}^2$. Follow the [deformation retraction](index.md) by projection onto $X$
to obtain $r$, and take a section $i$ by fixing the other coordinates in $Y$. Every fibre of $r$
is path connected. The deformation stays in the fibres and the remaining factors are path
connected.

Suppose there were an H-space multiplication with unit $u$. Put $e=r(u)$ and join $i(e)$ to $u$ in
that fibre. Triangulate $X$ by suspending a triangulation of the projective plane and subdividing
to make $e$ a vertex. By homotopy extension for the subcomplex $\{e\}$, the path extends to a
homotopy from $i$ to a map $j$ with $j(e)=u$. Thus $rj$ is homotopic to the identity relative to
$e$.

The multiplication $(a,b)\mapsto r(j(a)\cdot j(b))$ would make $X$ an H-space. Its
translations by $e$ are homotopic to $rj$ relative to $e$ by the unit homotopies at $u$. The
suspended projective plane is a compact connected CW-complex. Its [integral homology has
torsion](../suspended-projective-plane/torsion-free-homology.md), so it is not contractible. Its
[rational acyclicity](../suspended-projective-plane/rationally-acyclic.md) gives Euler
characteristic one, contradicting the [vanishing required of such an
H-space](../../theorems/cw-compact-connected-h-space-not-contractible-implies-euler-zero.md).
$\blacksquare$
