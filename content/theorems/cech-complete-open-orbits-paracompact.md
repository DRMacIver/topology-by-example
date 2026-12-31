---
name: 'Paracompactness for Čech-complete spaces with open orbits and abelian homeomorphisms'
kind: implication
hypotheses: [cech-complete, open-orbits, abelian-homeomorphism-group]
conclusion: paracompact
status: lean
lean: TopologyByExample.Alpha.Feathered.paracompact_of_cech
lean_proof: "@TopologyByExample.Alpha.Feathered.paracompact_of_cech X t h1 h2 h3"
---
## Statement

A [Čech-complete](../properties/cech-complete.md) space with
[open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is [paracompact](../properties/paracompact.md).

## Proof

Each orbit [admits a compatible topological group structure and has
pointwise countable type](cech-complete-abelian-orbit-groups.md).
Thus it is [paracompact](pointwise-countable-type-group-implies-paracompact.md).

Restrict an open cover to each orbit, take locally finite open
refinements there and combine them. Since the orbits are open,
the sets are open in the whole space, and each point has a
neighbourhood in its own orbit meeting only finitely many members.
$\blacksquare$
