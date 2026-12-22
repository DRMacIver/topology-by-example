---
name: "Uniform metric bridge bouquet over Bing's Example H"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamUniformPort.UniformPortBing.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamUniformPort.UniformPortBing.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamUniformPort.UniformPortBing.nontrivial}
lean:
  type: TopologyByExample.LiphamUniformPort.UniformPortBing
  module: TopologyByExample.Spaces.LiphamUniformPortWitnesses
forms:
  subject: "the uniform metric bridge bouquet over Bing's Example H"
---
## Definition

Let $Y$ be the [uniform metric bridge tree](../uniform-metric-bridge-tree/index.md), let $P=\{a_i : i\in\omega_1\times\mathbb N\}$ be its set of apexes, and fix an apex $p_0\in P$. Every subset of $P$ is closed in $Y$. Let $B$ be [Bing's example H](../bing-example-h/index.md).

The space $X$ is the [uniform metric bridge bouquet](../../operators/uniform-metric-bridge-bouquet.md) over $B$. Its points are the points of $B$, the apexes $q\in P\setminus\{p_0\}$, and the pairs $(b,y)$ with $b\in B$ and $y\in Y\setminus P$. For $b\in B$ let $c_b:Y\to X$ send $p_0$ to $b$, send every other apex to itself, and send $y\in Y\setminus P$ to $(b,y)$. A set $W\subseteq X$ is open if $W\cap B$ is open in $B$ and $c_b^{-1}(W)$ is open in $Y$ for every $b\in B$.

Thus one copy of $Y$ is attached at $p_0$ to each point of $B$, and all the copies share their other apexes; a neighbourhood of a shared apex can be chosen in each copy independently. Setting $\pi(c_b(y))=y$ defines a continuous surjection $\pi:X\to Y$, which is open because $\pi(W)=\bigcup_{b\in B}c_b^{-1}(W)$. Each $c_b$ is an embedding, with $\pi\circ c_b$ the identity, $B$ is a closed subspace of $X$, and $c_b(G)$ is open in $X$ for every open set $G\subseteq Y\setminus P$.

## Description

The space is [biconnected](biconnected.md) with [no dispersion point](has-dispersion-point.md), and it [has no countable dispersion set](has-countable-dispersion-set.md). The shared apexes have no countable neighbourhood base, so it is [not first countable](first-countable.md) and [not homogeneous](homogeneous.md). It is [not separable](separable.md), [not Lindelöf](lindelof.md), [not a Baire space](baire.md) and [not locally connected](locally-connected.md). The fibre governs the separation properties: it is [Hausdorff](t2.md), [normal](normal.md) and [perfectly normal](perfectly-normal.md) but [not paracompact](paracompact.md). So a perfectly normal biconnected space need not be paracompact.
