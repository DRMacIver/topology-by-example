---
name: Compact sets in Lindelöf spaces with a $G_\delta$-diagonal
kind: general
concerns: {properties: [lindelof, gdelta-diagonal, compact]}
status: lean
lean: TopologyByExample.GDeltaSpace.compact_isGdelta
---
## Statement

In a [Lindelöf](../properties/lindelof.md) space $X$ with a
[$G_\delta$-diagonal](../properties/gdelta-diagonal.md), every compact
subset of $X$ is a $G_\delta$.

## Proof

Take the complements of a
[countable family of closed sets separating ordered pairs](lindelof-diagonal-closed-separation.md).
These open sets also separate ordered pairs. Given a compact subset
$K$ and $y\notin K$, the members missing $y$ cover $K$. Finitely many
suffice. Thus $K$ is the intersection of the finite unions of family
members that contain $K$, with the empty union allowed. There are only
countably many such unions. $\blacksquare$
