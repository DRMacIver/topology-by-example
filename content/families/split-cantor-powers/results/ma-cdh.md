---
name: 'The exceptional power under Martin’s axiom for σ-centred orders'
status: lean
lean: TopologyByExample.MartinPower.split_iff
order: 28
---
## Statement

Assume [Martin’s axiom for $\sigma$-centred orders](../../../axioms/martins-axiom-sigma-centred.md).
The power $X^I$ is countable dense homogeneous if and only if
$|I|\ne\mathfrak c$.

## Proof

*Sufficiency.* Below the continuum apply the
[matching theorem](../../../theorems/martin-powers-matching.md)
with $\kappa=\max(\aleph_0,|I|)$, using the
[tests and moves on the factor](matching.md). Above the continuum
there are [no countable dense sets](separability.md), so the
condition holds vacuously.

*Necessity.* At the continuum the
[obstruction for a separable factor](../values/not-cdh.md)
applies. $\blacksquare$
