---
name: 'Fewer than continuum many labels block all predictions of a sequence that predicts only graph points'
order: 6
status: lean
lean: TopologyByExample.SequenceApex.Safe.block
---
## Statement

In the notation of the [definition](../index.md), let $d$ be a sequence of
pairs in $Z$. Suppose that every point of the strip that $d$ predicts at a
chosen entry lies on the graph. There is a set $B$ of fewer than $\mathfrak c$
labels such that, whenever $d$ predicts a graph point at the entry of a
different graph point, at least one of their labels belongs to $B$.

## Proof

Otherwise the choice for $d$ in the third family could be made outside any prescribed set of fewer than
$\mathfrak c$ labels, using the existing entries as candidates.
It was therefore required. It supplied an entry and a predicted
point of the strip different from that entry's point, with the
predicted label reserved.

No other entry can occupy the reserved label. Even if it equals
the occupied label at this very entry, the predicted point differs
from the chosen point. It therefore lies off the graph,
contrary to hypothesis. $\blacksquare$
