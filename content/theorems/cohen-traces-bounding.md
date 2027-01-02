---
name: 'Countable traces imply $\mathfrak b=\aleph_1$'
kind: general
status: lean
lean: TopologyByExample.SetTheory.CohenRowTraces.Traces.bounding
---
## Statement

The first clause of the [Cohen trace hypothesis](../axioms/cohen-row-traces.md)
implies that the [bounding number](../axioms/bounding-number-aleph-one.md)
is $\aleph_1$.

## Proof

Take a [bounding scale](bounding-scales.md) of length $\mathfrak b$
strictly increasing under eventual domination. If $\mathfrak b$
exceeded $\aleph_1$, its first $\omega_2$ terms would contradict
the [obstruction to long scales](cohen-traces-long-scales.md).
The [reverse inequality](bounding-number-bounds.md) follows by bounding countably many functions
$f_i$ by $n\mapsto\max_{i\le n}f_i(n)$ eventually. $\blacksquare$
