---
name: Locally countable Baire $T_D$ spaces have countable $\pi$-character
kind: implication
hypotheses: [t-d, locally-countable, baire]
conclusion: countable-pi-character
status: lean
lean: TopologyByExample.CountablePiCharacter.of_td_baire_locallyCountable
---
## Statement

A [locally countable](../properties/locally-countable.md)
[Baire](../properties/baire.md) [$T_D$](../properties/t-d.md) space has
[countable $\pi$-character](../properties/countable-pi-character.md).

## Proof

Every nonempty open set contains a nonempty countable open set $W$.
In a Baire space $W$ cannot be meagre. Since
[non-isolated singletons are nowhere dense](locally-countable-second-category-td-implies-isolated-point.md),
$W$ contains an isolated point. Thus the isolated points are dense.

Fix a countable open neighbourhood $V$ of $x$. The isolated singletons
in $V$ form a countable local $\pi$-base at $x$, since every neighbourhood
of $x$ meets $V$ in a set with nonempty interior. $\blacksquare$
