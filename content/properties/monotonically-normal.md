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

## Motivation

In a monotonically normal space the open sets separating disjoint closed sets can be chosen so that they depend monotonically on the closed sets. This single condition is satisfied both by [metrizable](../theorems/metrizable-implies-monotonically-normal.md) spaces and by [generalised ordered](../theorems/go-space-implies-monotonically-normal.md) spaces, and it explains some of what they have in common. Every monotonically normal space is [hereditarily collectionwise normal](../theorems/monotonically-normal-implies-hereditarily-collectionwise-normal.md) and [countably paracompact](../theorems/monotonically-normal-implies-countably-paracompact.md). It need not be [paracompact](paracompact.md): the [ordinal space $\omega_1$](../spaces/omega-one/index.md) is not.
