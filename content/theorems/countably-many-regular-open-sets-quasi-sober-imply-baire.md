---
name: Quasi-sober spaces with countably many regular open sets are Baire
kind: implication
hypotheses: [countably-many-regular-open-sets, quasi-sober]
conclusion: baire
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.baire_of_quasiSober
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md) space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [Baire](../properties/baire.md).

## Proof

There are [only finitely many irreducible components](finite-regular-open-algebra.md).
Each component $C$ is closed and therefore has a generic point $p_C$.
This point belongs to no other component. Indeed, any closed set
containing $p_C$ contains its closure $C$, and the components are
maximal irreducible sets.

The complement of the other components is thus an open neighbourhood
of $p_C$ contained in $C$. Every dense open set meets this neighbourhood
and hence contains $p_C$, since any open set meeting $C$ contains $p_C$.
Every nonempty open set meets some component, so the chosen points form
a dense set contained in the intersection of all dense open sets.
$\blacksquare$
