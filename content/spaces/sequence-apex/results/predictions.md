---
name: 'Predictions on the graph'
order: 6
status: lean
lean: TopologyByExample.SequenceApex.Safe.block
---
## Statement

Suppose that all points of the strip predicted by a sequence $d$
at chosen entries lie on the graph. There is a set $B$ of fewer
than $\mathfrak c$ labels such that, whenever $d$ predicts a graph
point at a different graph point, at least one of their labels
belongs to $B$.

## Proof

Otherwise the third type of choice [in the definition](../index.md)
could be made outside any prescribed set of fewer than
$\mathfrak c$ labels, using the existing entries as candidates.
It was therefore required. It supplied an entry and a predicted
point of the strip different from that entry's point, with the
predicted label reserved.

No other entry can occupy the reserved label. Even if it equals
the occupied label at this very entry, the predicted point differs
from the chosen point. It therefore lies off the graph,
contrary to hypothesis. $\blacksquare$
