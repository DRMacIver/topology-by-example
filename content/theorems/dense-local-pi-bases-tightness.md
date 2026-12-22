---
name: Countable local $\pi$-bases on a dense set suffice under countable tightness
kind: general
concerns:
  properties: [countable-pi-character, countable-tightness]
status: lean
lean: TopologyByExample.CountablePiCharacter.of_dense
---
## Statement

Let $X$ have [countable tightness](../properties/countable-tightness.md).
If the points admitting a countable local $\pi$-base are dense in $X$,
then $X$ has [countable $\pi$-character](../properties/countable-pi-character.md).

## Proof

For $x\in X$, countable tightness gives a countable set $C$ of such points
with $x\in\overline C$. Choose a countable local $\pi$-base at each
$y\in C$ and take their union. This family is countable. Each open
neighbourhood of $x$ contains some $y\in C$, hence contains a member of
the family chosen at $y$. $\blacksquare$
