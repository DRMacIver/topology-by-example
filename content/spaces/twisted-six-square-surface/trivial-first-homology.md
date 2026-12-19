---
value: false
status: lean
lean: TopologyByExample.CWSurface.first
lean_proof: TopologyByExample.CWSurface.first true
---
As in the [untwisted calculation](../six-square-surface/trivial-first-homology.md),
the complements of the end graphs retract onto the opposite graphs and
their intersection retracts onto three circles. Take the cycles
$$
u=e_1-e_2,\qquad v=e_2-e_0,\qquad w=e_0-e_1
$$
in $H=H_1(\Theta)$ with integral coefficients. The last two form a
basis, and $u=-v-w$.

The twist reverses the orientation of $C_0$ at the right end. Thus
the Mayer–Vietoris map into $H\oplus H$ has columns
$(u,u),(v,-v),(w,-w)$. The last two generate the anti-diagonal.
Modulo it, addition identifies the target with $H$ and the first column
with $2u$. Since $u,v$ also form a basis, the cokernel is
$\mathbb Z\oplus\mathbb Z/2\mathbb Z$.

In degree zero the three columns are still $(1,-1)$. Their kernel is
free of rank two. By exactness the first homology of the surface is
an extension of this kernel by the preceding cokernel. Lifting a basis
of the kernel splits the extension, giving
$\mathbb Z^3\oplus\mathbb Z/2\mathbb Z$. $\blacksquare$
