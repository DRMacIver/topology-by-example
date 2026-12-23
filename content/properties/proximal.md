---
name: Proximal
aliases: []
role: secondary
cross_ids:
  pi-base: P000076
lean: TopologyByExample.ProximalSpace X
lean_invariant: TopologyByExample.ProximalSpace.invariant
forms:
  adjective: proximal
  predicate: is proximal
  negation: is not proximal
  plural: are proximal
  plural_negation: are not proximal
---
## Definition

A space is **proximal** if it admits a compatible uniformity for which the entourage player has a winning strategy in the following game.

In round $n$ the entourage player chooses an entourage $D_n$, then the point player chooses $x_n$. The first point is unrestricted, and thereafter $x_{n+1}\in D_n[x_n]$, where $D[x]=\{y:(x,y)\in D\}$. The entourage player wins if the sequence converges or $\bigcap_n D_n[x_n]=\varnothing$.

One may require the entourages to decrease, since replacing each move by its intersection with the preceding moves only restricts the possible replies and shrinks the final intersection.

## Motivation

Proximality is a game-theoretic uniformity property introduced to study [Corson compact](corson-compact.md) spaces and Eberlein compacta. Every [compact](compact.md) proximal [Hausdorff](t2.md) space is Corson compact, and every [metrizable](metrizable.md) space is proximal. The property is preserved by countable products and closed subspaces, providing a flexible tool for recognising well-behaved uniformizable spaces.
