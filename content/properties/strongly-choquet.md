---
name: Strongly Choquet
aliases: []
role: secondary
cross_ids:
  pi-base: P000206
lean: TopologyByExample.StronglyChoquetSpace X
lean_invariant: TopologyByExample.StronglyChoquetSpace.invariant
forms:
  adjective: strongly Choquet
  predicate: is strongly Choquet
  negation: is not strongly Choquet
  plural: are strongly Choquet
  plural_negation: are not strongly Choquet
---
## Definition

In the **strong Choquet game**, start with $V_{-1}=X$. At round $n$ the first player marks a point $x_n$ in an open set $U_n\subseteq V_{n-1}$, and the second player replies with an open set $V_n$ satisfying $x_n\in V_n\subseteq U_n$. The second player wins if $\bigcap_n U_n\ne\varnothing$.

A space is **strongly Choquet** if the second player has a winning strategy. This includes the empty space, where the first player cannot start. Equivalently both players may choose arbitrary neighbourhoods of the marked point. To pass from an open-set strategy to a neighbourhood strategy, feed it the interiors of the first player's moves. In the other direction, take the interiors of the replies.

## Motivation

The strong Choquet game describes completeness without mentioning a metric. Every [Čech complete](../theorems/cech-complete-implies-strongly-choquet.md) space is strongly Choquet, and every strongly Choquet space is a [Baire](../theorems/strongly-choquet-implies-baire.md) space. For [metrizable](../theorems/metrizable-strongly-choquet-implies-completely-metrizable.md) spaces the property is equivalent to complete metrizability. It is more general than Čech completeness: the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is strongly Choquet but not Čech complete.
