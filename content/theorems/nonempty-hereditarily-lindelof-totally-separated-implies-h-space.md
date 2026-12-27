---
name: Nonempty hereditarily Lindelöf totally separated spaces admit H-space structures
kind: implication
hypotheses: [hereditarily-lindelof, totally-separated]
conditions: [nonempty]
conclusion: h-space
status: lean
lean: TopologyByExample.CountableDeletion.h_space_of_hereditarilyLindelof
---
## Statement

Every nonempty [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[totally separated](../properties/totally-separated.md) space admits
an [H-space structure](../properties/h-space.md).

## Proof

Fix a point $e$. The complements of the clopen neighbourhoods of $e$
cover $X\setminus\{e\}$ by total separation. This subspace is Lindelöf,
so there are clopen neighbourhoods $U_n$ of $e$ with intersection
$\{e\}$. Allow repetitions and append copies of $X$ if necessary.

For $x\ne e$ let $r(x)$ be the least $n$ with $x\notin U_n$, and set
$r(e)=\infty$. Multiply two points by choosing the one of smaller rank,
choosing the left argument in a tie. The point $e$ is a two-sided unit.
Away from $(e,e)$ the choice depends locally on finitely many clopen
conditions, so multiplication agrees with a projection on a neighbourhood.
At $(e,e)$ continuity follows since the product of two points of any
neighbourhood of $e$ belongs to that neighbourhood. $\blacksquare$
