---
name: Eventually constant sequences in the Cantor set with the image of their limit
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.EventuallyConstantGraph
  module: TopologyByExample.Spaces.EventuallyConstantGraph
forms:
  subject: the space of eventually constant sequences in the Cantor set with the image of their limit
---
## Definition

Let $\Gamma=\{0,1\}^{\mathbb N}$ be the Cantor set, and fix a continuous surjection $f\colon\Gamma\to[0,1]$. For a function $x\colon\omega_1\to\Gamma$ and $u\in\Gamma$ we say that $x$ *is eventually $u$* if there is $\alpha<\omega_1$ with $x(\xi)=u$ for all $\xi>\alpha$. The set $Y$ consists of all pairs
$$(x,f(u))\in\Gamma^{\omega_1}\times[0,1]\quad\text{such that $x$ is eventually $u$}.$$
It carries the subspace topology of the product.

## Description

A point $(x,s)$ of $Y$ is determined by $x$. So the space is a set of eventually constant functions with a topology that is finer than that of pointwise convergence.

The space is $T_1$ and [completely regular](completely-regular.md), and [sequentially compact](sequentially-compact.md). It is [totally separated](totally-separated.md) and [not zero-dimensional](zero-dimensional.md). The reason is that [an open and closed set that contains a point with a constant function $x$ contains points with every second coordinate](results/clopen-sets-second-coordinate.md).

It is [not weakly locally compact](weakly-locally-compact.md), [not first countable](first-countable.md), [not separable](separable.md) and [not normal](normal.md).

Adding one point to the space gives a [totally disconnected space that is not totally separated](../doubled-eventually-constant-graph/index.md).
