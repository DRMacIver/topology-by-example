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

Let $C = \{0\} \cup \{2^{-m} : m \in \mathbb{N}\}$, and let $E_d = \{x \in \ell^2(\mathbb{N}, \mathbb{R}) : x_n \in C \text{ for all } n \in \mathbb{N}\}$ be the [dyadic presentation of complete Erdős space](../complete-erdos-space/index.md), with its inherited $\ell^2$ norm $\lVert \cdot \rVert$. In the countable product $\mathbb{R}^{\mathbb{N}} \times \mathbb{R}$ with the product topology, define the norm-graph map $g : E_d \to \mathbb{R}^{\mathbb{N}} \times \mathbb{R}$ by
$$g(x) = ((x_n)_{n \in \mathbb{N}}, \lVert x \rVert),$$
and let $p = (0, 1)$, where $0$ denotes the identically zero sequence. The **Erdős norm-graph extension** is the subspace
$$Y = g[E_d] \cup \{p\} \subseteq \mathbb{R}^{\mathbb{N}} \times \mathbb{R}.$$

## Description

The space is [completely metrizable](completely-metrizable.md), [second countable](second-countable.md), and [totally disconnected](totally-disconnected.md), with [cardinality continuum](cardinality-c.md), but it is [not totally separated](totally-separated.md): the distinct points $g(0)$ and $p$ belong to exactly the same clopen subsets.
