---
name: Erdős norm-graph extension
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.ErdosNormExtension
  module: TopologyByExample.Spaces.ErdosNormExtension
forms:
  subject: the Erdős norm-graph extension
references:
- source: engelking-dimension-1978
  locator: Example 1.4.7 and Problem 1.4.B(b)
---
## Definition

Let $E_d$ be the [dyadic presentation of complete Erdős space](../complete-erdos-space/index.md).
In $\mathbb R^{\mathbb N}\times\mathbb R$, with the product topology, put
$$g(x)=((x_n)_n,\lVert x\rVert),\qquad p=(0,1).$$
The **Erdős norm-graph extension** is the subspace
$$Y=g[E_d]\cup\{p\}.$$
Here $0$ in the definition of $p$ denotes the identically zero sequence.

## Description

The space is [completely metrizable](completely-metrizable.md) and
[totally disconnected](totally-disconnected.md), but
[not totally separated](totally-separated.md): the distinct points $g(0)$
and $p$ belong to exactly the same clopen subsets. It is
[second countable](second-countable.md) and has
[cardinality continuum](cardinality-c.md).
