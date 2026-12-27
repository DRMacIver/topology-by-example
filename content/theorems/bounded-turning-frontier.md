---
name: 'Filling in a boundary of bounded turning'
kind: general
concerns: {properties: [locally-connected, connected]}
status: lean
lean: TopologyByExample.isBoundedTurning_of_frontier
---
## Statement

Let $S$ be closed in a real normed space. If $\partial S$ has
[bounded turning](bounded-turning-local.md), so does $S$.

## Proof

Take $x,y\in S$ at distance $r$. Use the segment $L=[x,y]$ if $L\subseteq S$.
Otherwise the components of $L\cap S$ through $x$ and $y$ each meet
$\partial S$. Indeed the first point of exit from $S$, travelling from
either end towards a chosen point of $L\setminus S$, is in $\partial S$
and the segment up to it stays in $S$. More precisely, take the infimum
of the parameters outside $S$ along this parametrised subsegment.

Join the two boundary points by a connected subset of $\partial S$ of
diameter at most $Cr$, where $C$ is a turning constant for the boundary.
Its union with the two initial segments is connected, contains $x,y$
and has diameter at most $(C+2)r$ by the triangle inequality. $\blacksquare$
