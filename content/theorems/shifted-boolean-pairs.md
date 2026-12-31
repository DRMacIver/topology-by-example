---
name: 'Some point of Baire space, its left shift and their sum all avoid a given meagre set'
kind: general
concerns:
  properties: [baire, countable-extent]
status: lean
lean: TopologyByExample.NodecOrbit.shift_pair
---
## Statement

Write $\oplus$ for coordinatewise bitwise exclusive or on
[Baire space](../spaces/baire-space/index.md) $P=\mathbb N^{\mathbb N}$,
and let $T:P\to P$ be the left shift, $Tx(n)=x(n+1)$. For any meagre
$M\subseteq P$ there is an $x\in P$ with $x,Tx,x\oplus Tx\notin M$.

## Proof

The shift and the map $x\mapsto x\oplus Tx$ are continuous open
surjections. To prescribe an image $y$ choose $x(0)$ arbitrarily
and successively set $x(n+1)$ to $y(n)$ in the first case and
to $x(n)\oplus y(n)$ in the second. In either case the image
of a cylinder prescribing the first $k+1$ entries of $x$ is the
cylinder prescribing the resulting first $k$ entries of $y$.

Both preimages of $M$ are therefore meagre. Together with $M$
they cannot cover $P$ by the Baire theorem. $\blacksquare$
