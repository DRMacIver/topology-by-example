---
name: Multiplying a point preserves local arc connectedness
kind: general
concerns: {properties: [locally-arc-connected, t1]}
status: lean
lean: TopologyByExample.WithOrigins.locallyArcConnectedSpace
---
## Statement

Let $X$ be [locally arc connected](../properties/locally-arc-connected.md) and
[$T_1$](../properties/t1.md), and choose $p\in X$. Form a disjoint sum of copies
of $X$ indexed by a set $I$, then identify the copies of each $x\ne p$, leaving
the copies of $p$ distinct. This quotient is locally arc connected.

## Proof

Each copy of $X$ maps injectively and continuously into the quotient. The image
of an open set $U$ in one copy is open, since its preimage in any other copy is
$U\setminus\{p\}$, which is open by the $T_1$ property. Thus the copies are open
subspaces homeomorphic to $X$, and their images cover the quotient. Given a
point and an open neighbourhood, choose a copy through the point and then an
arc-connected open neighbourhood inside the preimage of the given one. Its
image is the required arc-connected open neighbourhood. $\blacksquare$
