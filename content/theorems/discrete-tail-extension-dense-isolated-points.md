---
name: 'Isolated points are dense in a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
clauses:
  - [result.dense-isolated-points]
status: lean
lean: TopologyByExample.DiscreteTailExtension.denseIsolated
---
## Statement

Every [discrete tail extension](../operators/discrete-tail-extension.md)
has a [dense set of isolated points](../properties/dense-isolated-points.md).

## Proof

The leaves are isolated. Every neighbourhood of a root $x$ contains
$d(x,n)$ for all sufficiently large $n$, so the leaves are dense. $\blacksquare$
