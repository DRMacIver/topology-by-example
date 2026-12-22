---
name: 'Cofinite $\omega_1$'
aliases: []
family: cofinite-topology
hypothesis: [uncountable]
hypothesis_phrase: $X$ is uncountable
order: 5
witness:
  X: TopologyByExample.OmegaOne
witness_proofs:
  uncountable: TopologyByExample.CofiniteOrdinals.omega_one_uncountable
example: 'the set $\omega_1$ of countable ordinals'
example_name: 'the cofinite topology on $\omega_1$'
construction: base
lean:
  module: TopologyByExample.Theorems.CofiniteProfiles
forms:
  subject: 'the cofinite topology on $\omega_1$'
---
## Definition

The space is the set $\omega_1$ of countable ordinals with the cofinite topology. The open sets are the empty set and the
sets with finite complement.

## Description

It belongs to the [family of cofinite spaces](../../families/cofinite-topology/index.md) and has
[cardinality $\aleph_1$](cardinality-aleph-one.md).

Whether the space has a nonconstant path is not decided by ZFC when $\aleph_1 < \mathfrak c$. It has one if
[the unit interval is a union of $\aleph_1$ disjoint nonempty closed sets](../../axioms/interval-aleph-one-closed-partition.md), by
[a direct construction](../../theorems/interval-partition-cofinite-uncountable-implies-nonconstant-path.md), and the space then has
[pointed contractions](../../theorems/cofinite-nonconstant-path-implies-pointed-contractions.md), so it is
[contractible](../../theorems/nonempty-pointed-contractions-contractible.md). Under
[Martin’s axiom for $\sigma$-centred posets](../../axioms/martins-axiom-sigma-centred.md) and $\aleph_1 < \mathfrak c$,
[every path is constant](../../theorems/ma-sigma-centred-cofinite-less-than-c-implies-totally-path-disconnected.md).
