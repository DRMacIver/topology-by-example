---
name: The Proper Forcing Axiom refutes the existence of an NSV ccc tower
kind: general
status: lean
lean: TopologyByExample.SetTheory.not_existsNSVTower_of_pfa
axiom_implication:
  hypothesis: pfa
  conclusion: ~nsv-tower
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md) there is no [NSV ccc tower](../axioms/nsv-tower.md).

## Proof

The Proper Forcing Axiom implies both the [Open Coloring Axiom](pfa-implies-oca.md) and [$\mathsf{MA}(\aleph_1)$](pfa-implies-ma-aleph-one.md). These two together [refute the existence of an NSV ccc tower](oca-ma-refutes-nsv-tower.md). $\blacksquare$
