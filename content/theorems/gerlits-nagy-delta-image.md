---
name: Continuous images preserve the Gerlits–Nagy δ property
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.image
---
## Statement

Every continuous image of a space with the
[Gerlits–Nagy $\delta$ property](gerlits-nagy-delta.md) has the $\delta$ property.

## Proof

Let $f\colon X\to Y$ be a continuous surjection. Given an open
[$\omega$-cover](gamma-and-omega-covers.md) of $Y$, take a family
$\mathcal L$ containing it and closed under lower limits of sequences.
Inverse images commute with lower limits and carry the cover to an open
$\omega$-cover of $X$. Surjectivity keeps each inverse image proper,
and to cover a finite set it suffices to cover its image. Hence the family
of inverse images of members of $\mathcal L$ contains $X$.
Surjectivity gives $Y\in\mathcal L$. $\blacksquare$
