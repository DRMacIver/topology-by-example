---
name: 'Discontinuity'
order: 5
status: lean
lean: TopologyByExample.JonesGraph.Example.not_continuous
---
## Statement

The function $f$ of a Jones graph is discontinuous.

## Proof

If $f$ were continuous, the functions $(x,y)\mapsto f(x)$ and
$(x,y)\mapsto y$ would agree on a closed set containing the
[dense graph](dense.md), hence everywhere. This is impossible at
$(0,f(0)+1)$. $\blacksquare$
