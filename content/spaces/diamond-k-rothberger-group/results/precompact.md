---
name: 'Precompactness'
status: lean
lean: TopologyByExample.Alpha.DiamondGroup.precompact
order: 7
---
## Statement

The [group](../index.md) is *precompact*. For every neighbourhood
$U$ of zero, finitely many translates of $U$ cover $G$.

## Proof

Choose a finite set $D$ of coordinates such that every point of
$G$ vanishing on $D$ belongs to $U$. There are only finitely many
possible restrictions to $D$. Choose one representative $g\in G$
of each restriction realised in $G$. Every point $x$ with that
restriction satisfies $x-g\in U$, so $x\in g+U$.
$\blacksquare$
