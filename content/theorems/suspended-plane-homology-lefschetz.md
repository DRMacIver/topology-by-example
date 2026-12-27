---
name: Odd Lefschetz numbers via the suspended complex projective plane
kind: general
concerns: {properties: [fixed-point-property, torsion-free-homology], spaces: [suspended-complex-projective-plane]}
status: lean
lean: TopologyByExample.CWPower.odd_of_negative
---
## Statement

Suppose a continuous map from $X$ to the
[suspension of the complex projective plane](../spaces/suspended-complex-projective-plane/index.md)
induces homology isomorphisms in every degree with each of the
coefficient rings $\mathbb Z,\mathbb Q,\mathbb F_2$.
For every continuous $f:X\to X$ there is an integer $k$ such that
the Lefschetz number of $f$ is $1-2k$.

## Proof

The [homology calculation on the suspension](../spaces/suspended-complex-projective-plane/fixed-point-property.md)
shows that $X$ is path connected and has infinite cyclic integral
homology in degrees $0,3,5$, vanishing elsewhere. Write $r,s$ for
the integer multipliers in degrees $3,5$. They give the rational
multipliers too, by clearing denominators. Hence $L(f)=1-r-s$.

Every mod-two cycle in either degree lifts to an integral cycle.
Indeed the boundary of an integral lift is twice a cycle, whose
class is killed by two. Integral homology in the preceding degree
is torsion free, so this cycle bounds. Subtract twice a filling
from the lift. Thus the actions on mod-two homology, and on its
dual, are the reductions of $r,s$.

The [square calculation on the suspension](../spaces/suspended-complex-projective-plane/fixed-point-property.md)
and [transfer of detection](cup-one-detection-map.md) show that
the cup-one square of the nonzero mod-two class $a$ in degree three
is nonzero in degree five. By naturality $f^*$ kills $a$ exactly
when it kills its square. Hence $r,s$ have the same parity, so
$r+s=2k$ with $k$ integral. $\blacksquare$
