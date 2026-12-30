---
name: Independent clopen tests inside any nonempty open set
status: lean
lean: TopologyByExample.ColourGraph.free_outside
order: 100
---
## Statement

There are $2^{\mathfrak c}$ clopen tests such that, for every
nonempty open set $U$, all but countably many tests are freely
prescribable inside $U$. This means any choice of answers to any
countably many of the remaining tests occurs at a point of $U$.

## Proof

Use stages $j$ whose tests are permitted everywhere. There are
$2^{\mathfrak c}$ such stages. For example, all requests
$(E,D\setminus E)$ with $E\ne\varnothing$ leave the test
unmodified. In the formal construction the schedule also repeats
$(\varnothing,D)$ once for each index below $2^{\mathfrak c}$,
and these repetitions alone suffice.

Take an open rectangle with nonempty trace inside $U$ and refine
its horizontal side to a [supported prescription](../../../theorems/supported-prescriptions-retain-colours.md).
Discard the countably many tests mentioned by that prescription.
Adjoining arbitrary answers to countably many of the remaining tests
preserves support, since every new positive entry is permitted on
all of $D$. Realize the enlarged prescription in a colour on the
vertical side of the rectangle. $\blacksquare$
