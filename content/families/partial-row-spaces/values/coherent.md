---
property: coherent
value: true
status: lean
lean: TopologyByExample.InitialRows.coherent
---
Let $K,H$ be compact [saturated sets](../../../properties/coherent.md).
A pair of prefixes is *compatible* if the prefixes agree wherever both
are defined. The compatible pairs form a closed subset of $K\times H$,
since two opposite one-position tests witness incompatibility.

Compatible prefixes are [comparable](../results/specialisation.md)
because their domains are initial segments. The map sending a compatible
pair to its longer prefix is continuous. For an open set $U$, the longer
prefix belongs to $U$ precisely when at least one input does.

The image is $K\cap H$. Saturated sets contain all extensions of their
members, and each $p\in K\cap H$ comes from $(p,p)$. Thus $K\cap H$
is compact. $\blacksquare$
