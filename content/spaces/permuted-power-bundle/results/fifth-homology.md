---
name: Two-torsion in fifth homology
order: 7
status: lean
lean: TopologyByExample.TriangleGroups.PermutedPower.fifth
---
## Statement

The integral homology group $H_5(E;\mathbb Z)$ contains an
element of order two.

## Proof

Take the [product class](product-class.md)
$z\in H_5(B\times M;\mathbb Z)$ of order two, and fix $m\in M$.
Since projection onto $B$ kills $z$, so does the map
$e_m(b,x)=(b,m)$. The [transfer formula](transfer.md) gives
$T(j_m)_*z=z$. Thus $(j_m)_*z$ is nonzero and twice it is zero. $\blacksquare$
