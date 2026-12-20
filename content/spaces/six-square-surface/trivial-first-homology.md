---
value: false
status: lean
lean: TopologyByExample.CWSurface.first
lean_proof: TopologyByExample.CWSurface.first false
---
Take the open cover obtained by removing $\Theta_R$ and by removing
$\Theta_L$. Each part retracts onto the remaining graph by sliding the
cylinder coordinate to that end. The intersection retracts onto the
three disjoint middle circles. Use integral coefficients.

In the directed edges of $\Theta$ write
$$
u=e_1-e_2,\qquad v=e_2-e_0,\qquad w=e_0-e_1.
$$
These are cycles representing the three circles. A chain is a cycle
precisely when its three coefficients sum to zero. Thus $v,w$ form a
basis of $H=H_1(\Theta)$ and $u=-v-w$.

The Mayer–Vietoris map from $\mathbb Z^3$ to $H\oplus H$ has columns
$(u,-u),(v,-v),(w,-w)$. Its image is the anti-diagonal, so addition
identifies its cokernel with $H$. In degree zero all three columns
are $(1,-1)$, giving a free kernel of rank two. Exactness expresses
the first homology of the surface as an extension of this kernel by
the cokernel in degree one. The extension splits by lifting a basis
of the kernel. Hence the first homology is $\mathbb Z^4$. $\blacksquare$
