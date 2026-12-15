---
name: An infinite space with countably many continuous self-maps is T₀
kind: implication
hypotheses: [countable-endomorphisms, ~finite]
conclusion: t0
status: lean
lean: TopologyByExample.CountableEndomorphisms.t0_of_infinite
lean_proof: "by have : Infinite X := ⟨h2⟩; exact TopologyByExample.CountableEndomorphisms.t0_of_infinite"
---
## Statement

Every infinite space with [countably many continuous self-maps](../properties/countable-endomorphisms.md)
is [$T_0$](../properties/t0.md).

## Proof

If two distinct points were topologically indistinguishable, any map
taking values in this pair would be continuous. Indeed, the preimage
of each open set would be either empty or the whole space. Choosing the
values independently on a countably infinite subset would give uncountably
many continuous self-maps. $\blacksquare$
