---
property: proximal
value: true
status: lean
lean: TopologyByExample.RankedSupports.Mixed.proximal
lean_proof: 'TopologyByExample.RankedSupports.Mixed.proximal k'
---
Use the uniformity inherited from the binary cube. Enumerate
the countable support of each point by increasing finite subsets.
At inning $n$ require agreement on the $n$th finite subset for
every previously played point.

Suppose the resulting balls have a common point $z$. Every
coordinate in the union of the played supports is tested at
all sufficiently late innings. The play therefore converges
coordinatewise to $z$ restricted to this union, with zeros
elsewhere. This restriction belongs to the product because
erasing labels preserves both admission rules. $\blacksquare$
