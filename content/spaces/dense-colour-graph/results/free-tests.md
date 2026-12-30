---
name: Independent clopen tests inside any nonempty open set
status: lean
lean: TopologyByExample.ColourGraph.independent_tests
order: 100
---
## Statement

A *clopen test* is a yes or no question about the points of the graph
whose two answers each hold on a clopen set.
There are $2^{\mathfrak c}$ clopen tests such that, for every
nonempty open set $U$, all but countably many tests are freely
prescribable inside $U$. This means any choice of answers to any
countably many of the remaining tests occurs at a point of $U$.

## Proof

Use stages $j$ whose tests are permitted everywhere. There are
$2^{\mathfrak c}$ such stages, since every scheduled pair
$(E,D\setminus E)$ with $\varnothing\ne E\subseteq D$ leaves the
test unmodified. Each such test depends only on the horizontal
coordinate and is clopen there.

Take an open rectangle with nonempty trace inside $U$ and refine
its horizontal side to a [supported prescription](../../../theorems/supported-prescriptions-retain-colours.md).
Discard the countably many tests mentioned by that prescription.
Adjoining arbitrary answers to countably many of the remaining tests
preserves support, since every new positive entry is permitted on
all of $D$. Realize the enlarged prescription in a colour on the
vertical side of the rectangle. $\blacksquare$
