---
value: true
status: lean
lean: TopologyByExample.Spaces.GapGrid.unique
---
Every translation preserves the order in both directions and hence is a
homeomorphism. Conversely, $x\le y$ means that every open neighbourhood
of $x$ contains $y$, so every homeomorphism preserves the order and
therefore its covers.

The cover steps are $E=(1,0)$, $B=(0,2)$ and $C=(0,3)$. Indeed, a
positive horizontal displacement allows a first step $E$, and a purely
vertical displacement of at least four allows a first step $B$ with
another vertical step left over. None of the three listed steps admits
an intermediate point.

From every point two $C$ steps reach the same endpoint as three $B$
steps. This coincidence determines both steps. The weight $2i+j$
increases by two or three on each cover. For two and three covers to
give the same total increase, the shorter path must use only $C$ and
the longer only $E$ and $B$. The horizontal displacement is zero, so the
longer path uses only $B$.

Thus a homeomorphism preserves $C$ and $B$ at every point and also the
remaining step $E$. It commutes with translation by $C-B=(0,1)$ and by
$E$, so it is itself a translation. Exactly one translation takes any
given point to any prescribed point. $\blacksquare$
