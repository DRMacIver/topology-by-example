---
name: A copy of the Stone–Čech compactification of the naturals is an uncountable compact set
kind: implication
hypotheses: [contains-beta-nat]
conclusion: ~compact-sets-countable
status: lean
lean: TopologyByExample.ContainsBetaNat.not_compactSetsCountable
lean_proof: 'TopologyByExample.ContainsBetaNat.not_compactSetsCountable (X := X) inferInstance'
---
## Statement

If a space [contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md),
then [some compact subset is uncountable](../properties/compact-sets-countable.md).

## Proof

The space $\beta\mathbb N$ is [compact](../spaces/stone-cech-naturals/compact.md)
and has [cardinality $2^{\mathfrak c}$](../spaces/stone-cech-naturals/results/cardinality.md).
An embedding preserves both properties of the copy.
$\blacksquare$
