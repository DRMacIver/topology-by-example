---
name: 'Pseudometrizable'
aliases: []
role: secondary
cross_ids:
  pi-base: P000121
lean: TopologicalSpace.PseudoMetrizableSpace X
lean_invariant: TopologyByExample.Homeomorph.pseudoMetrizable_iff
forms:
  adjective: 'pseudometrizable'
  predicate: 'is pseudometrizable'
  negation: 'is not pseudometrizable'
  plural: 'are pseudometrizable'
  plural_negation: 'are not pseudometrizable'
---
## Definition

A space $X$ is **pseudometrizable** if it admits a pseudometric $d$
whose open balls form a base for its topology. A *pseudometric* is a
symmetric function $d : X \times X \to [0,\infty)$ satisfying $d(x,x)=0$
and $d(x,z) \le d(x,y)+d(y,z)$ for all $x,y,z$. Distinct points may
have distance zero. The open ball of radius $r>0$ about $x$ consists
of all $y$ with $d(x,y)<r$.

## Motivation

A pseudometric is a distance for which distinct points may be at distance zero. For [T₀](../theorems/pseudometrizable-t0-implies-metrizable.md) spaces pseudometrizability is the same as [metrizability](../theorems/metrizable-implies-pseudometrizable.md), and in general it has the same consequences apart from the separation of points: the space is [paracompact](../theorems/pseudometrizable-implies-paracompact.md), [perfectly normal](../theorems/pseudometrizable-implies-perfectly-normal.md) and [first countable](first-countable.md). An [indiscrete pair of points](../spaces/indiscrete-pair/index.md) is the simplest example that is not metrizable.
