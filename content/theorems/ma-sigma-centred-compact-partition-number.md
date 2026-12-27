---
name: The compact partition number under Martin’s axiom for $\sigma$-centred posets
kind: general
concerns: {properties: [has-cofinite-topology, totally-path-disconnected]}
axioms: [martins-axiom-sigma-centred]
status: lean
lean: TopologyByExample.CardinalCharacteristics.compactPartitionNumber_eq_continuum_of_ma
---
## Statement

Under [Martin’s axiom for $\sigma$-centred posets](../axioms/martins-axiom-sigma-centred.md)
the [compact partition number](compact-partition-number.md) equals
$\mathfrak c$.

## Proof

The compact partition number is at most $\mathfrak c$.
Give a set of that minimum size the cofinite topology. It admits
a [nonconstant path](cofinite-path-threshold.md). Under the
hypothesis [no smaller cardinality than $\mathfrak c$ allows this](ma-sigma-centred-cofinite-less-than-c-implies-totally-path-disconnected.md).
$\blacksquare$
