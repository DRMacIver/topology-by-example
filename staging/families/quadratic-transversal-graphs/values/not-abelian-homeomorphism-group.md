---
property: abelian-homeomorphism-group
value: false
when: [two-nonzero, reflected]
status: lean
lean: TopologyByExample.SharpGraphs.QuadraticGraph.not_abelian
lean_proof: 'TopologyByExample.SharpGraphs.QuadraticGraph.not_abelian D L J h_two_nonzero'
---
Let $j\in J$. By the theorem on [nearby points](../../../theorems/transversal-graph-nearby-points.md), applied to a point whose coordinates
$\pi_k$ have third entry $\chi_1$, there is a nonzero $b\in B_j$. Let $x,y\in X$ be the points with $\pi_j(x)=\theta$, $\pi_j(y)=b$ and all other
coordinates $\pi_k$ equal to $0$. For the [homeomorphisms](uniquely-homogeneous.md) $T_x$ and $T_y$ we get
$$
\pi_j(T_xT_y(0))=-b+\theta,\qquad \pi_j(T_yT_x(0))=\theta+b .
$$
These are different since $2b\ne0$. $\blacksquare$
