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
