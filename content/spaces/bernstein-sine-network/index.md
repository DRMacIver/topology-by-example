---
name: Sine continuum network with a Bernstein graph
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BernsteinSineNetwork.Space
  module: TopologyByExample.Spaces.BernsteinSineNetwork
forms:
  subject: the sine continuum network with a Bernstein graph
---
## Definition

Let $N=\bigcup_n K_n$ be the [sine continuum network](../sine-continuum-network/index.md)
in $E=\mathbb R\times Y$, where $Y=C(K,\mathbb R)$ with the supremum norm
and $K$ is the [iterated radial sine continuum](../arcless-hereditarily-decomposable-continuum/index.md).

Take the [partial Bernstein graph](../../theorems/bernstein-graph-meets.md)
$G\subseteq E$. Each vertical line $\{t\}\times Y$ contains at most one
point of $G$. For every $y\in Y$ and every uncountable closed set
$C\subseteq\mathbb R$, the product $C\times\{y\}$ meets $G$.
The space is $X=N\cup G$ with the subspace topology from $E$.

## Description

The graph makes $X$ a [Baire space](baire.md), while the network ensures
[connectedness](connected.md) and [local connectedness](locally-connected.md).
Every compact subset of the graph is
[countable](../../theorems/bernstein-graph-compact.md). This prevents
the added points from creating a [nonconstant path](totally-path-disconnected.md).
Since each vertical level gains at most one point, $X$ still has a
[countable dispersion set](has-countable-dispersion-set.md).
