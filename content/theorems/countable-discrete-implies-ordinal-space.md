---
name: 'Countable discrete spaces are ordinal spaces'
kind: implication
hypotheses: [countable, discrete]
conclusion: ordinal-space
status: lean
lean: TopologyByExample.OrdinalTopologySpace.of_countable_discrete
---
## Statement

Countable discrete spaces are ordinal spaces.

## Proof

Embed the underlying set in $\mathbb N$ and use the induced well order.
The initial segment through any point $x$ is open in the order topology,
since it is either the whole space or the open ray below the next point.
Deleting the finitely many predecessors of $x$ leaves an open singleton.
Thus the order topology is discrete. The same construction applies to
the empty set. $\blacksquare$
