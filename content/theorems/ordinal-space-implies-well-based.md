---
name: 'Ordinal spaces are well-based'
kind: implication
hypotheses: [ordinal-space]
conclusion: well-based
status: lean
lean: TopologyByExample.OrdinalTopologySpace.wellBased
---
## Statement

Ordinal spaces are well-based.

## Proof

At a point $x$ other than the least point, the
[intervals](ordinal-space-implies-compact-open-basis.md) $(a,x]$
form a neighbourhood basis. They decrease as $a$ runs through the
well-ordered set of predecessors of $x$. The least point is isolated. $\blacksquare$
