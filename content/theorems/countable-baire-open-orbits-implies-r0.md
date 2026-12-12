---
name: Countable Baire spaces with open orbits are R₀
kind: implication
hypotheses: [countable, baire, open-orbits]
conclusion: r0
status: lean
lean: TopologyByExample.r0Space_of_countable_baire_openOrbits
---
## Statement

Every [countable](../properties/countable.md) [Baire space](../properties/baire.md)
with [open homeomorphism orbits](../properties/open-orbits.md)
is [R₀](../properties/r0.md).

## Proof

Each orbit is nonempty and open, hence nonmeagre. Since it is countable,
some singleton in it has closure with nonempty interior. This interior
contains the point itself, since every open set meeting the closure of
a singleton contains its point. Homeomorphisms carry this property to
every point of the orbit. Thus $x\in\operatorname{int}\overline{\{x\}}$
for every $x$.

If $x\in\overline{\{y\}}$, then every open neighbourhood of $x$
contains $y$. In particular $y\in\operatorname{int}\overline{\{x\}}$,
which proves symmetry of specialisation. $\blacksquare$
