---
name: Step functions with values in the sine continuum network
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.StepFunctions TopologyByExample.SineContinuumNetwork.Space"
  module: TopologyByExample.Spaces.JonesChains
forms:
  subject: the space of step functions with values in the sine continuum network
---
## Definition

Let $N$ be the [sine continuum network](../sine-continuum-network/index.md). The space is the [space of step functions](../../glossary/step-functions-omega-one.md) $S(N)$. Its points are the functions $f\colon[0,\omega_1]\to N$ for which there are countable ordinals $a_1<\dots<a_n$ such that $f$ is constant on each of the intervals $[0,a_1]$, $(a_1,a_2]$, …, $(a_n,\omega_1]$. The topology is that of pointwise convergence.

## Description

The space is [connected](connected.md) and [locally connected](locally-connected.md), but every path in it is [constant](totally-path-disconnected.md). It has [no countable dispersion set](has-countable-dispersion-set.md).

The space is [completely regular](completely-regular.md). It satisfies the [countable chain condition](countable-chain-condition.md), but it is [not separable](separable.md). It is a [Fréchet–Urysohn space](frechet-urysohn.md) that is [not first countable](first-countable.md). It is [metacompact](metacompact.md), but it is neither [countably paracompact](countably-paracompact.md) nor [pseudocompact](pseudocompact.md). It has [cardinality $\mathfrak c$](cardinality-c.md), and it is [meagre in itself](second-category.md).
