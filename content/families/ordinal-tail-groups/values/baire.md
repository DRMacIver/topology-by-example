---
property: baire
value: false
status: lean
lean: TopologyByExample.OrdinalTail.not_baire
---
For each natural number $n$, having at least $n$
[adjacent changes](../results/changes.md) is an open condition.
It is dense. To add a change to $x$ while keeping a prescribed
countable test and the existing changes, choose a nonmaximal
$i$ outside the test and outside all pairs witnessing existing
changes. Add the [singleton](../results/size.md) $\{i\}$.
This creates a change at $i$ without losing any of the old ones.
Iteration gives density. The intersection of these dense open
sets is empty since each point has only finitely many changes. $\blacksquare$
