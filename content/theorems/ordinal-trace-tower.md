---
name: 'The tower number and hitting traces on ordinal patches'
kind: general
concerns:
  properties: [pseudocompact, countably-compact]
status: lean
lean: TopologyByExample.CompactTraces.hitting_iff
---
## Statement

There exists an [ordinal trace extension](../families/ordinal-trace-extensions/index.md)
with hitting traces if and only if
[$\mathfrak t=\aleph_1$](../axioms/tower-number-aleph-one.md).

## Proof

*From the tower number.* Use the traces
[reconstructed from the initial Franklin–Rajagopalan space](ordinal-trace-initial.md).

*To the tower number.* A hitting extension is
[pseudocompact](../families/ordinal-trace-extensions/results/pseudocompactness.md)
and [completely regular](zero-dimensional-implies-completely-regular.md)
by its [clopen base](../families/ordinal-trace-extensions/values/zero-dimensional.md).
It is [separable](../families/ordinal-trace-extensions/values/separable.md),
hence [ccc](separable-implies-countable-chain-condition.md),
and has [cardinality $\aleph_1$](../families/ordinal-trace-extensions/values/cardinality-aleph-one.md).
If $\mathfrak t>\aleph_1$, the
[compactness bound](tower-ccc-pseudocompact-cardinality-aleph-one.md)
contradicts [noncompactness](../families/ordinal-trace-extensions/values/compact.md).
The [tower number is uncountable](tower-number-uncountable.md). $\blacksquare$
