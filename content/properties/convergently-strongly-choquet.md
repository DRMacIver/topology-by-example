---
name: Convergently strongly Choquet
aliases: []
role: secondary
counted: false
lean: (TopologyByExample.ConvergentlyStronglyChoquetSpace X)
lean_invariant: TopologyByExample.ConvergentlyStronglyChoquetSpace.invariant
forms:
  adjective: convergently strongly Choquet
  predicate: is convergently strongly Choquet
  negation: is not convergently strongly Choquet
  plural: are convergently strongly Choquet
  plural_negation: are not convergently strongly Choquet
references:
  - {source: de-brecht-quasi-polish, locator: "Definition 50", note: "the game, for nonempty spaces"}
---
## Definition

In the [strong Choquet game](strongly-choquet.md), the first player
marks a point $x_n$ in an open set $U_n$ inside the last reply, and the
second player replies with an open $V_n$ satisfying $x_n\in V_n\subseteq U_n$.
The initial move is unrestricted.

A space is **convergently strongly Choquet** if the second player has
a strategy ensuring that for some $x\in\bigcap_n U_n$, every neighbourhood
of $x$ contains some $U_n$. The point may depend on the play.

## Motivation

The nested sets $U_n$ form a neighbourhood base at the resulting point.
For [second countable $T_0$ spaces](../theorems/second-countable-t0-convergently-strongly-choquet-implies-quasi-polish.md)
this gives a game characterisation of quasi-Polishness.

## Conventions

One can also play with arbitrary neighbourhoods, requiring membership in
all $U_n$ and the same refinement condition. To simulate open play, take
interiors of the marked neighbourhoods. To simulate neighbourhood play
with open moves, take interiors of the replies.
