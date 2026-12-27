---
property: connected
value: true
when: [higher]
status: lean
lean: TopologyByExample.CDHBernstein.Bernstein.connected
lean_proof: 'Subtype.preconnectedSpace (TopologyByExample.CDHBernstein.Bernstein.connected A.property h_higher).2'
---
Suppose $X$ were the union of two disjoint nonempty sets open in $X$.
Write them as $U\cap X$ and $W\cap X$ with $U,W$ open in $V$.
By [density](../results/density.md), $U\cap W=\varnothing$.
The closed set $F=V\setminus(U\cup W)$ misses $X$ and so is countable.

In dimension greater than one, any $a,b\notin F$ can be joined by two
segments avoiding $F$. Choose $z$ outside every line through $a$ or $b$
and a point of $F$. These countably many closed nowhere dense lines
cannot cover the [Baire space](../../../theorems/completely-metrizable-implies-baire.md) $V$.
Then $[a,z]\cup[z,b]$ misses $F$. This contradicts the separation of
$V\setminus F$ by $U,W$. $\blacksquare$
