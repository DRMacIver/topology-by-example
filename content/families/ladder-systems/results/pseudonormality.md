---
name: 'Pseudonormality and countable screens'
order: 17
status: lean
lean: TopologyByExample.LadderSystems.Data.pseudonormal_iff
---
## Statement

The space is [pseudonormal](../../../properties/pseudonormal.md)
if and only if every countable $B\subseteq I$ can be screened.

## Proof

*Sufficiency.* Let $F,H$ be disjoint closed sets with $F$ countable.
The [separation argument](normality.md) only uses a screen for
the tips belonging to $F$.

*Necessity.* Take the [closed](closed-tips.md) sets of tips
indexed by $B$ and its complement. The former is countable, so
pseudonormality gives disjoint open neighbourhoods. Shrink at
each tip as in the [normality criterion](normality.md). $\blacksquare$
