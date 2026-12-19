---
property: homogeneous
value: false
status: lean
lean: TopologyByExample.TorsionPrisms.nonhomogeneous
lean_proof: "TopologyByExample.TorsionPrisms.nonhomogeneous m o"
---
With an attachment, every homeomorphism fixes the
[unique cut point](not-orbits.md), and the space contains other points.

For the prism alone take a point $y$ in a top-dimensional open cell
of $Y$, of dimension $n$. The cell is open in $Y$ because the union of
the other closed cells is its complement. At $(y,1/2)$ there is an open
ball neighbourhood of dimension $n+1$, while at $(y,0)$ there is an
open half-ball neighbourhood centred at its boundary. The local homology
of a space $X$ at $x$ is $H_*(X,X\setminus\{x\};\mathbb Z)$. By excision
it can be computed in either neighbourhood at its centre. Puncturing the
ball gives the homotopy type of $S^n$ and puncturing the half-ball gives
that of a closed hemisphere by radial projection. Thus the degree $n+1$
local groups are $\mathbb Z$ and zero respectively, so no homeomorphism
sends one point to the other. $\blacksquare$
