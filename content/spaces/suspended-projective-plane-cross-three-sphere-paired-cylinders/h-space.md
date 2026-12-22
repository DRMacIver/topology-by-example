---
value: false
status: lean
lean: TopologyByExample.HSpaceTransferGadgets.SP3Paired.hspace
---
Let $r$ collapse both attached cylinders and the interval coordinate of the prism and then project onto $\Sigma\mathbb{RP}^2$. Write $B$ for this factor. Fixing the other coordinates gives a section $i$. Each fibre is path connected, since the other factors are path connected and each attachment lies in a single fibre.

Suppose there were an H-space multiplication with unit $u$ and put $e=r(u)$. Triangulate $B$ with $e$ as a vertex by suspending a triangulation of the real projective plane and subdividing at $e$ if necessary. By homotopy extension for the subcomplex $\{e\}$, a path in the fibre from $i(e)$ to $u$ extends to a homotopy from $i$ to a map $j$ with $j(e)=u$. Hence $rj$ is homotopic to the identity relative to $e$.

Then $(x,y)\mapsto r(j(x)\cdot j(y))$ gives an H-space structure on $B$ with unit $e$. Indeed the two unit homotopies descend by composition with $j$ and $r$ to homotopies relative to $e$ ending at $rj$. But the suspended projective plane has [torsion in homology](../suspended-projective-plane/torsion-free-homology.md), so it is not contractible. Its [rational acyclicity](../suspended-projective-plane/rationally-acyclic.md) gives Euler characteristic one, whereas [a noncontractible compact connected CW H-space has Euler characteristic zero](../../theorems/cw-compact-connected-h-space-not-contractible-implies-euler-zero.md). $\blacksquare$
