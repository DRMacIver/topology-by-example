---
name: The condensed part of a Luzin set
kind: general
concerns:
  properties: [baire, second-countable]
status: lean
lean: TopologyByExample.IsLuzinSet.baireSpace_condensedPart
---
## Statement

Let $Y$ be a [second countable](../properties/second-countable.md) space and let $L\subseteq Y$ be an uncountable set
meeting every meagre subset of $Y$ in a countable set. Let $C$ be the set of points of $L$ all of whose neighbourhoods
contain uncountably many points of $L$. Then $C$, with the subspace topology, is a [Baire space](../properties/baire.md).

## Proof

Each point of $L\setminus C$ lies in a member $V$ of a countable base with $V\cap L$ countable. So $L\setminus C$ is
countable.

If $C$ is not a Baire space, some nonempty open $M\subseteq C$ is meagre in $C$. A nowhere dense subset of a subspace is
nowhere dense in the whole space, so $M$ is meagre in $Y$, and hence $M=M\cap L$ is countable. Write $M=U\cap C$ with $U$ open in $Y$. Then
$$
U\cap L\subseteq M\cup(L\setminus C)
$$
is countable. But $U$ is a neighbourhood of a point of $C$, a contradiction. $\blacksquare$
