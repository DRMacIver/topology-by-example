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

Proximal spaces are defined by a game in which one player tries to force the other's points to converge by choosing entourages of a uniformity. The game gives a common reason for several good properties: a proximal space is a [$W$-space](../theorems/proximal-implies-w-space.md), and it is [collectionwise normal](../theorems/proximal-implies-collectionwise-normal.md) and [countably paracompact](../theorems/proximal-implies-countably-paracompact.md). Every [pseudometrizable](../theorems/pseudometrizable-implies-proximal.md) space is proximal, and so is every [Corson compact](../theorems/corson-compact-implies-proximal.md) one. The [ordinal space $\omega_1$](../spaces/omega-one/index.md) is proximal but not pseudometrizable.
