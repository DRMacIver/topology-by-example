---
name: 'Simultaneous bounded orbits on entire sections'
kind: general
concerns: {properties: [aspherical, trivial-first-homology]}
status: lean
lean: TopologyByExample.Unicritical.fillsJordanCurves_iInter_sectionLocus
---
## Statement

For each index $i$, let $d_i\ge2$ be an integer and $A_i,P_i$ entire.
For parameter $t$ start the $i$th orbit at $A_i(t)$ and iterate
$w\mapsto w^{d_i}+P_i(t)$. The set of $t$ for which every orbit
is bounded [fills its Jordan curves](jordan-filling-retract.md).
The orbits can have different bounds.

## Proof

Fix one index. All iterates are entire functions of $t$.
A bounded orbit stays within radius $\max(2,|P_i(t)|)$, since beyond
this radius the modulus increases at least geometrically by the
reverse triangle inequality. The radius is a continuous majorant on
the boundedness locus, so this locus has
[no bounded complementary component](entire-family-bounds.md).
Any point inside a Jordan curve in the locus must belong to it.
Otherwise the curve traps the complementary component of this
point inside. The same holds in the intersection by applying this
argument separately to each index. $\blacksquare$
