---
name: Eventually constant sequences in the Cantor set with one doubled point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.DoubledEventuallyConstantGraph
  module: TopologyByExample.Spaces.EventuallyConstantGraph
forms:
  subject: the space of eventually constant sequences in the Cantor set with one doubled point
---
## Definition

Let $\Gamma=\{0,1\}^{\mathbb N}$ be the Cantor set, and fix a continuous surjection $f\colon\Gamma\to[0,1]$. For a function $x\colon\omega_1\to\Gamma$ and $u\in\Gamma$ we say that $x$ *is eventually $u$* if there is $\alpha<\omega_1$ with $x(\xi)=u$ for all $\xi>\alpha$. The set $Y$ consists of all pairs
$$(x,f(u))\in\Gamma^{\omega_1}\times[0,1]\quad\text{such that $x$ is eventually $u$}.$$
This is the [space of eventually constant sequences with the image of their limit](../eventually-constant-graph/index.md). Fix $a,b\in\Gamma$ with $f(a)=0$ and $f(b)=1$, and let $c\colon\omega_1\to\Gamma$ be constant with value $a$. The space is $Y\cup\{e\}$ with $e=(c,1)$, as a subspace of $\Gamma^{\omega_1}\times[0,1]$.

The point $e$ does not lie in $Y$, since $c$ is eventually $a$ and $f(a)=0$. So exactly two points of the space have the first coordinate $c$, namely $(c,0)$ and $e$.

## Description

The space is $T_1$ and [completely regular](completely-regular.md), and [sequentially compact](sequentially-compact.md). It is [totally disconnected](totally-disconnected.md) and [not totally separated](totally-separated.md), since no open and closed set separates $(c,0)$ from $e$.

It is [not weakly locally compact](weakly-locally-compact.md), [not first countable](first-countable.md), [not separable](separable.md) and [not normal](normal.md).
