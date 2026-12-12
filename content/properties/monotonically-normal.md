---
name: Monotonically normal
role: secondary
cross_ids:
  pi-base: P000109
lean: TopologyByExample.MonotonicallyNormalSpace X
lean_invariant: TopologyByExample.Homeomorph.monotoneNormal_iff
forms:
  adjective: monotonically normal
  predicate: is monotonically normal
  negation: is not monotonically normal
  plural: are monotonically normal
  plural_negation: are not monotonically normal
---
## Definition

A space $X$ is **monotonically normal** if it is [T₁](t1.md) and one can assign to each point $x$ and open set $U$ containing $x$ an open neighbourhood $\mu(x,U)$ of $x$ so that
$$
\mu(x,U)\cap\mu(y,V)\ne\varnothing
\quad\Longrightarrow\quad x\in V\ \text{or}\ y\in U.
$$
