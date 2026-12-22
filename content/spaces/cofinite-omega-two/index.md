---
name: 'Cofinite $\omega_2$'
aliases: []
family: cofinite-topology
hypothesis: [uncountable]
hypothesis_phrase: $X$ is uncountable
order: 6
witness:
  X: TopologyByExample.InitialOrdinal (Cardinal.aleph 2)
witness_proofs:
  uncountable: TopologyByExample.CofiniteOrdinals.aleph_two_uncountable
example: 'the least ordinal $\omega_2$ of cardinality $\aleph_2$'
example_name: 'the cofinite topology on $\omega_2$'
construction: base
lean:
  module: TopologyByExample.Theorems.CofiniteProfiles
forms:
  subject: 'the cofinite topology on $\omega_2$'
---
## Definition

The space is the least ordinal $\omega_2$ of cardinality $\aleph_2$, viewed as the set of all smaller ordinals, with the
cofinite topology. The open sets are the empty set and the sets with finite complement.

## Description

It belongs to the [family of cofinite spaces](../../families/cofinite-topology/index.md). Whether its cardinality
$\aleph_2$ is [less than $\mathfrak c$](cardinality-less-than-c.md) or
[less than $2^{\mathfrak c}$](cardinality-less-than-2-to-c.md) is independent of ZFC.

Whether the space has a nonconstant path is not decided by ZFC when $\aleph_2 < \mathfrak c$. It has one if
[the unit interval is a union of $\aleph_1$ disjoint nonempty closed sets](../../axioms/interval-aleph-one-closed-partition.md), by
[a direct construction](../../theorems/interval-partition-cofinite-uncountable-implies-nonconstant-path.md), and the space then has
[pointed contractions](../../theorems/cofinite-nonconstant-path-implies-pointed-contractions.md), so it is
[contractible](../../theorems/nonempty-pointed-contractions-contractible.md). Under
[Martin’s axiom for $\sigma$-centred posets](../../axioms/martins-axiom-sigma-centred.md) and $\aleph_2 < \mathfrak c$,
[every path is constant](../../theorems/ma-sigma-centred-cofinite-less-than-c-implies-totally-path-disconnected.md).
