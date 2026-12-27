---
property: cw-complex
value: true
status: lean
lean: TopologyByExample.BlowUp.CP.cw
lean_proof: TopologyByExample.BlowUp.CP.cw n
---
Filter $\mathbb{CP}^n$ by the coordinate subspaces $\mathbb{CP}^j$
on the first $j+1$ coordinates. To pass from $j-1$ to $j$ use the
characteristic map on the closed unit ball in $\mathbb C^j$
$$
v\longmapsto [v:\sqrt{1-\|v\|^2}:0:\cdots:0].
$$
On the interior division by the positive coordinate identifies the
image with $\mathbb C^j$, since the radial function
$r/\sqrt{1-r^2}$ takes $[0,1)$ homeomorphically onto $[0,\infty)$.
The boundary maps into $\mathbb{CP}^{j-1}$. Start at the single
point $\mathbb{CP}^0$. The finitely many closed balls cover the space
by their images and the space is [Hausdorff](manifold.md), so their
maps give the weak topology. $\blacksquare$
