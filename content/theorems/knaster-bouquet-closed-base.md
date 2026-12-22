---
name: Sequence properties of the closed base of a Knaster–Kuratowski bouquet
kind: transfer
operator: knaster-bouquet
clauses:
  - [~result.first-countable, arg1.first-countable]
  - [~result.frechet-urysohn, arg1.frechet-urysohn]
  - [~result.sequential, arg1.sequential]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.sequential_base
lean_proof: "⟨fun _ ↦ TopologyByExample.KnasterDowkerBouquet.first_base, fun _ ↦ TopologyByExample.KnasterDowkerBouquet.frechet_base, fun _ ↦ TopologyByExample.KnasterDowkerBouquet.sequential_base⟩"
---
## Statement

If a [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md) is
[first countable](../properties/first-countable.md),
[Fréchet–Urysohn](../properties/frechet-urysohn.md) or
[sequential](../properties/sequential.md), its base has the same property.

## Proof

The base is a closed subspace. First countability and the Fréchet–Urysohn
property pass to every subspace. A sequentially closed subset of the base
is sequentially closed in the bouquet, since every limit of a sequence of
base points belongs to the base. Sequentiality of the bouquet therefore
makes the subset closed. $\blacksquare$
