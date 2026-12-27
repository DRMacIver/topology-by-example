---
name: Clopen separations and four-point retracts
kind: general
concerns:
  properties: [totally-separated, contractible]
  operators: [two-open-points]
  spaces: [pseudocircle]
status: lean
lean: TopologyByExample.TwoOpenPoints.retract_of_isClopen
---
## Statement

Let $A$ be a clopen subset of $X$ and let $x\in A$, $y\notin A$.
Then $x,y$ and the two added points in the
[extension by two isolated points](../operators/two-open-points.md)
form a copy of the [pseudocircle](../spaces/pseudocircle/index.md)
which is a retract of the extension.

## Proof

Send the two lower points of the pseudocircle to $x,y$ and its
upper points to the added pair. This is continuous because any
open set containing either old point contains the added pair.
In reverse, send $A$ and its complement in $X$ to the respective
lower points and return the added points to the upper ones.
The trace on $X$ of the inverse image of any open set is open
by clopenness. If this trace is nonempty then both upper points
belong to the open set, so the inverse image contains both added
points. The reverse map is therefore continuous and is a left
inverse to the first. $\blacksquare$
