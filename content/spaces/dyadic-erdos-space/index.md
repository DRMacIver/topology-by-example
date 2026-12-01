---
name: Dyadic Erdős space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CompleteErdosSpace
  module: TopologyByExample.Spaces.CompleteErdosProperties
forms:
  subject: the dyadic Erdős space
---
## Definition

Put $C=\{0\}\cup\{2^{-m}:m\in\mathbb N\}$ and let
$$E_d=\{x\in\ell^2(\mathbb N,\mathbb R):x_n\in C\text{ for every }n\}.$$
Give $E_d$ the metric inherited from the real Hilbert space $\ell^2$:
$$d(x,y)=\left(\sum_{n=0}^\infty (x_n-y_n)^2\right)^{1/2}.$$

## Description

This space is [completely metrizable](completely-metrizable.md) and
[second countable](second-countable.md). It is
[totally separated](totally-separated.md) but
[not zero-dimensional](zero-dimensional.md), and it is
[not σ-compact](sigma-compact.md). Its [cardinality is the continuum](cardinality-c.md).
