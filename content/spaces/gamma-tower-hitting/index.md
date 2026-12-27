---
name: 'Countably compact $\gamma\mathbb N$-spaces with nonnormal successors'
family: gamma-towers
hypothesis: [hitting, bad-successors]
requires: [ch]
hypothesis_phrase: 'the chain is hitting and the successor subspace fails normality'
order: 5
witness:
  C: 'TopologyByExample.GammaTowers.canonical'
witness_proofs:
  hitting: 'TopologyByExample.GammaTowers.canonical_hits.mpr (TopologyByExample.towerNumber_eq_aleph_one_of_continuum_eq required_pos_ch)'
  bad-successors: 'TopologyByExample.GammaTowers.canonical_bad_of_ch required_pos_ch'
example: 'the initial Franklin–Rajagopalan space under CH'
construction: base
lean:
  module: TopologyByExample.Spaces.GammaTowerWitnesses
forms:
  subject: 'a countably compact $\gamma\mathbb N$-space with nonnormal successors'
---
## Definition

Use a [$\gamma\mathbb N$-space](../../families/gamma-towers/index.md) with a hitting
chain and a nonnormal successor subspace. Under
[CH](../../axioms/ch.md) the [initial Franklin–Rajagopalan chain](../../theorems/gamma-tower-initial.md)
is [hitting](../../families/gamma-towers/results/realisable.md) since
[$\mathfrak t=\aleph_1$](../../theorems/ch-implies-tower-number-aleph-one.md).
Its successor subspace is nonnormal because CH
[excludes](../../axioms/uncountable-q-set.md) the
[required $Q$-set](../../families/gamma-towers/results/successor-q.md).

## Description

Hitting gives [countable compactness](../../families/gamma-towers/results/countably-compact.md).
The space is [ultranormal](../../families/gamma-towers/values/ultranormal.md) but fails
[complete normality](../../families/gamma-towers/results/separation.md) by the
[successor test](../../families/gamma-towers/results/successor-test.md).
