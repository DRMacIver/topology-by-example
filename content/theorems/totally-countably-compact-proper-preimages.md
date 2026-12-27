---
name: 'Proper preimages of totally countably compact spaces'
kind: general
concerns:
  properties: [totally-countably-compact]
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.preimage
---
## Statement

Let $f:X\to Y$ be a continuous closed map with compact fibres.
If $Y$ is [totally countably compact](../properties/totally-countably-compact.md),
then so is $X$. In particular the property passes to closed subspaces.

## Proof

For each sequence in $X$, some compact set $K\subseteq Y$ contains infinitely
many terms of its image. It suffices to show that $f^{-1}[K]$ is compact.

Take an open cover of $f^{-1}[K]$ by sets open in $X$. At each $y\in K$
finitely many members cover the fibre. Their union $U_y$ contains the
preimage of the open neighbourhood $Y\setminus f[X\setminus U_y]$ of $y$.
Finitely many of these neighbourhoods cover $K$ and the corresponding
finite families give a finite subcover. Apply this to the inclusion of a
closed subspace for the last assertion. $\blacksquare$
