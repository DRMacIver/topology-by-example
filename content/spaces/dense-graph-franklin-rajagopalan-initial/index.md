---
name: Graph on a dense set in the initial part of the Franklin–Rajagopalan space
construction:
  operator: dense-graph
  args: [franklin-rajagopalan-initial]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨TopologyByExample.DenseGraph.v (TopologyByExample.FranklinRajagopalanInitial.natPoint 0)⟩"}
lean:
  type: TopologyByExample.DenseGraph.onDense TopologyByExample.FranklinRajagopalanInitial
  module: TopologyByExample.Theorems.DenseGraphNormal
forms:
  subject: the graph on a dense set in the initial part of the Franklin–Rajagopalan space
---
## Definition

Let $X$ be the [initial part of the Franklin–Rajagopalan space](../franklin-rajagopalan-initial/index.md). It is separable. The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$. It consists of the points of $X$, the *vertices*, and of countably many edges for each ordered pair of different points of a fixed countable dense subset of $X$. Each edge is an open copy of the real line that runs from the first point of the pair to the second.

## Description

The set of vertices is closed in $G(X)$ and carries the topology of $X$. The space $X$ is [separable](../franklin-rajagopalan-initial/separable.md), so $G(X)$ is [separable](../../theorems/dense-graph-covering.md). It is [connected](../../theorems/dense-graph-connected.md). Since $X$ is [first countable](../franklin-rajagopalan-initial/first-countable.md), it is Fréchet–Urysohn. So $G(X)$ is [locally path connected](../../theorems/dense-graph-local-paths.md), and hence path connected.

The space $X$ is [normal](../franklin-rajagopalan-initial/normal.md), and hence [so is $G(X)$](../../theorems/dense-graph-normal.md). But the closed subspace $X$ is [not Lindelöf](../franklin-rajagopalan-initial/lindelof.md) and [not perfectly normal](../franklin-rajagopalan-initial/perfectly-normal.md). So $G(X)$ is a separable, normal, locally path connected space that is neither Lindelöf nor perfectly normal.
