---
name: 'Compact sets in spaces with a σ-locally finite base'
kind: general
concerns:
  properties: [sigma-locally-finite-base, countable-type]
status: lean
lean: TopologyByExample.CountableTypeSpace.countable_character_of_sigmaLocallyFiniteBase
---
## Statement

If $X$ has a [σ-locally finite base](../properties/sigma-locally-finite-base.md),
then every compact subset of $X$ has
[countable character](../properties/countable-type.md).

## Proof

Write a base as a countable union of locally finite families.
For a compact set $K$, retain only those basic sets meeting $K$.
In each family finitely many survive. Indeed $K$ is covered by
neighbourhoods each meeting only finitely many members of that family,
and finitely many such neighbourhoods cover $K$.

Thus the retained sets form a countable family. Those lying inside a
given open neighbourhood of $K$ cover $K$, so finitely many suffice.
The finite unions containing $K$ give the required countable outer base. $\blacksquare$
