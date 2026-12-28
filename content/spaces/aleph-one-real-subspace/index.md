---
name: 'A set of reals of cardinality $\aleph_1$'
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.RealCodes.uncountable
    lean_proof: 'letI := TopologyByExample.RealCodes.uncountable; inferInstance'
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.RealCodes.uncountable
    lean_proof: 'letI := TopologyByExample.RealCodes.uncountable; inferInstance'
lean:
  type: TopologyByExample.RealCodes.Space
  module: TopologyByExample.Spaces.RealCodes
forms:
  subject: 'the set of reals of cardinality $\aleph_1$'
---
## Definition

Take the injection $q:\omega_1\to\mathbb R$ used for the
[left-ray refinement](../coded-left-ray-omega-one/index.md).
Give $q[\omega_1]$ the ordinary subspace topology of the real line.

## Description

By its [embedding in the real line](embeddable-in-real-line.md)
the space is [second countable](../../theorems/embeddable-in-real-line-implies-second-countable.md)
and [metrizable](../../theorems/embeddable-in-real-line-implies-metrizable.md).
In particular it is [$\omega$-Lindelöf](../../theorems/second-countable-implies-omega-lindelof.md).

Suppose [$\mathfrak p=\mathfrak c$](../../axioms/pseudo-intersection-number-continuum.md)
and the [continuum hypothesis](../../axioms/ch.md) fails.
The [cardinality](cardinality-aleph-one.md) is then
[less than $\mathfrak c$](../../theorems/not-ch-cardinality-aleph-one-implies-cardinality-less-than-c.md).
The space is therefore both a
[Q-space](../../theorems/p-eq-c-second-countable-t1-small-imply-every-subset-gdelta.md)
and a [$\gamma$-space](../../theorems/pseudo-intersection-number-continuum-small-omega-lindelof-implies-gamma-space.md).
