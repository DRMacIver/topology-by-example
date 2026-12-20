---
name: Countable π-character from countable character on a dense set
kind: general
concerns:
  properties: [countable-tightness, first-countable, countable-pi-character]
status: lean
lean: TopologyByExample.NetworkPiCharacter.of_dense
---
## Statement

Let $X$ have [countable tightness](../properties/countable-tightness.md).
If the points admitting a [countable neighbourhood base](../properties/first-countable.md)
form a dense set, then $X$ has
[countable π-character](../properties/countable-pi-character.md).

## Proof

Fix $x\in X$. By countable tightness there is a countable subset $C$
of the given dense set with $x\in\overline C$. For each $y\in C$ choose
a countable base $\mathcal B_y$ of open neighbourhoods of $y$.

The union $\bigcup_{y\in C}\mathcal B_y$ is a countable family of
nonempty open sets. Every open neighbourhood $U$ of $x$ meets $C$
at some $y$, so $U$ contains a member of $\mathcal B_y$. Hence the
union is a local π-base at $x$. $\blacksquare$
