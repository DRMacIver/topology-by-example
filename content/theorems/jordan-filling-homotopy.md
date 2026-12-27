---
name: 'Based homotopy groups of plane sets filling Jordan curves'
kind: general
concerns: {properties: [aspherical, finite-fundamental-group]}
status: lean
lean: TopologyByExample.FillsJordanCurves.subsingleton_homotopyGroup
---
## Statement

If $S\subseteq\mathbb C$ [fills its Jordan curves](jordan-filling-retract.md)
then $\pi_n(S,x)=0$ for every $x\in S$ and $n\ge1$.

## Proof

Represent a class by $f:[0,1]^n\to S$ equal to $x$ on the boundary.
The [plane retraction](jordan-filling-peano.md) onto the filled hull
of its image exists since the image of the cube is a [locally connected](compact-locally-connected-image.md)
continuum. Denote the retraction by $r$. Then
$$
 H(t,u)=r((1-t)f(u)+t x)
$$
contracts $f$ to $x$ and fixes every point in the domain where
$f$ takes the value $x$. In particular this is a based contraction. $\blacksquare$
