---
name: Lindelöfness from countable extent, meta-Lindelöfness and finite orbits and torsion
kind: implication
hypotheses: [t0, torsion-homeomorphism-group, finitely-many-orbits, meta-lindelof, countable-extent]
conclusion: lindelof
status: lean
lean: TopologyByExample.OrbitCovers.lindelof_of_countableExtent
---
## Statement

Every [T₀](../properties/t0.md) [meta-Lindelöf](../properties/meta-lindelof.md) space with a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
and [countable extent](../properties/countable-extent.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

Each orbit is [an antichain in the specialisation order](t0-torsion-finitely-many-orbits-implies-d-space.md).
Starting at any point, a strict descent therefore stops after finitely
many steps at a closed point. Thus every point has a closed specialisation.
Take a point-countable open refinement of a given open cover.
By Zorn's lemma choose a maximal set $D$ of closed points meeting each
member of the refinement at most once. Indeed, the union of a chain of
such sets has the same property.

The set $D$ has no accumulation point. Around any point take a member
of the refinement and remove the one possible point of $D$ distinct
from the given point. Hence $D$ is countable. Only countably many
members of the refinement meet $D$. By maximality they cover all closed
points and therefore the whole space. Passing to the original cover
gives a countable subcover. $\blacksquare$
