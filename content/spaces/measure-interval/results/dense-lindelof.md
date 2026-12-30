---
name: 'A dense Lindelöf subspace is equivalent to a Sierpiński set'
order: 5
status: lean
lean: TopologyByExample.MeasureInterval.lindelof_tests
---
## Statement

The following are equivalent.

1. A [Sierpiński set](../../../axioms/exists-sierpinski-set.md) exists.
2. $X$ has a dense subspace all of whose subspaces are Hurewicz.
3. $X$ has a dense Lindelöf subspace.
4. $X$ has an uncountable subspace of countable extent.

## Proof

Apply the [dense Lindelöf subspace theorem](../../../theorems/measure-traces-dense-lindelof.md)
to $(0,1)$. In the first implication, a Sierpiński set $S$ gives
the dense set $(S+\mathbb Q)\cap(0,1)$. Conversely the subspace
in the fourth condition already is a Sierpiński set on the line.

Any dense Lindelöf subspace is uncountable by
[full outer measure](dense-sets.md), and has countable extent.
It therefore [cannot be strongly Choquet](../../../theorems/measure-traces-strong-countable-extent.md),
so is [not Borel in $X$](borel-sets.md). $\blacksquare$
