---
property: homogeneous
value: false
status: lean
lean: TopologyByExample.CWSquarePrisms.nonhomogeneous
lean_proof: "TopologyByExample.CWSquarePrisms.nonhomogeneous a o"
---
With an oscillating cylinder there are [infinitely many orbits](not-orbits.md),
which [precludes homogeneity](../../../theorems/homogeneous-implies-finitely-many-orbits.md).

For the prism alone, choose $y$ in the interior of a top-dimensional
cell of $Y$, of dimension $n$. This interior is open since the other
closed cells cover its complement. In $X=Y\times I$ the points
$(y,1/2)$ and $(y,0)$ have neighbourhoods modelled on a ball and
a half-ball in dimension $n+1$, respectively, with the second point
on the flat boundary. By excision the integral local homology group
$H_{n+1}(X,X\setminus\{x\})$ is computed in such a
neighbourhood of $x$. Puncturing the ball at its centre gives the
homotopy type of $S^n$, while puncturing the half-ball at the centre
of its flat face gives that of a closed hemisphere. The local groups
are therefore $\mathbb Z$ and zero, so no homeomorphism sends
the first point to the second. $\blacksquare$
