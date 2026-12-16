---
name: Two-point Erdős dispersion double
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.DispersionDouble.Space
  module: TopologyByExample.Spaces.DispersionDouble
forms:
  subject: the two-point Erdős dispersion double
---
## Definition

Let $C$ be the [complete Erdős dispersion space](../complete-erdos-dispersion-space/index.md),
with its specified complete metric $d$, dispersion point $p=(0,0)$, and point
$q=F(0)=(0,1)$. Put
$$a(x)=d(x,p)d(x,q).$$
The **two-point Erdős dispersion double** is
$$X=\{(x,a(x)):x\in C\}\ \cup\ \{(x,-a(x)):x\in C\},$$
with the subspace topology of $C\times\mathbb R$. Write
$u_+(x)=(x,a(x))$ and $u_-(x)=(x,-a(x))$.

## Description

The maps $u_+$ and $u_-$ identify $X$ with
[two closed copies of $C$ meeting exactly at the points over $p$ and $q$](results/two-closed-copies.md).
The space is [completely metrizable](completely-metrizable.md),
[second countable](second-countable.md), and
[not $\sigma$-compact](sigma-compact.md).
The common point $u_+(p)=u_-(p)$ is a
[dispersion point](has-dispersion-point.md).
There is a [continuous map from $X$ to $\mathbb R/\mathbb Z$ with no continuous real lift](results/nonliftable-circle-map.md).
