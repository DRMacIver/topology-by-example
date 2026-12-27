---
name: 'The first uncountable power under Martin’s axiom'
when: [aleph-one]
status: lean
lean: TopologyByExample.MartinPower.split_first
order: 27
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../../../axioms/martins-axiom-aleph-one.md).
The first uncountable power is countable dense homogeneous.

## Proof

The factor admits [binary tests and local moves](matching.md)
satisfying the hypotheses of the
[matching theorem](../../../theorems/martin-powers-matching.md).
Take $\kappa=\aleph_1$. There are at most continuum many
coordinates, and every $\sigma$-centred order satisfies the
countable chain condition because an antichain meets each
centred piece at most once. $\blacksquare$
