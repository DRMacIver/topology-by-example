---
property: strongly-2-homogeneous
value: true
status: lean
lean: TopologyByExample.RadialTopology.BooleanSum.stronglyTwoHomogeneousSpace
---
Let $a\ne b$ and $c\ne d$ be points of $X$. We use the result on [moving a point inside an open set](../results/local-moves.md) twice. For the open set $X$ it gives a homeomorphism $e$ with $e(a)=c$. Then $e(b)\ne c$. For the open set $X\setminus\{c\}$ it gives a homeomorphism $f$
with $f(e(b))=d$ and $f(c)=c$. The composition $f\circ e$ maps $a$ to $c$ and $b$ to $d$. $\blacksquare$
