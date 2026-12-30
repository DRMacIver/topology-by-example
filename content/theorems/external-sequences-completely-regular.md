---
name: 'Complete regularity from normal punctures'
kind: general
concerns:
  properties: [completely-regular, t2, normal]
status: lean
lean: TopologyByExample.SequenceApex.Trace.completely_regular
---
## Statement

Let $X\subseteq Z$ with $Z$ [Hausdorff](../properties/t2.md).
Suppose $Z\setminus\{x\}$ is [normal](../properties/normal.md)
for every $x\in X$. Assign finitely many external sequences to each
point. Then the [refined space](external-sequences-closure.md)
is [completely regular](../properties/completely-regular.md).

## Proof

For a basic neighbourhood $\{x\}\cup(X\cap O)$, choose a tail of
each sequence at $x$ contained in $O$. In the punctured space the
union $F$ of these tails is closed. Indeed each tail together with
$x$ is compact in $Z$, and the union is finite.

On the punctured space choose a continuous function to $[0,1]$ equal
to zero on $F$ and one outside $O$. Restrict it to $X\setminus\{x\}$
and assign zero at $x$. It is continuous away from $x$ by refinement.
For any open neighbourhood of zero, its inverse image under the
function on the punctured space is open in $Z$ and contains $F$.
This gives continuity at $x$ as well. $\blacksquare$
