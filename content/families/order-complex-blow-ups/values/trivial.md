---
property: trivial-first-homology
value: true
when: [trivial]
status: lean
lean: TopologyByExample.BlowUp.Examples.first
lean_proof: "(TopologyByExample.BlowUp.Examples.first k r).mpr h_trivial"
---
The first integral homology vanishes for
$|I|,|W|,|H|$ by [acyclicity](connected.md) and for $|D|$ by
[simple connectivity](../../../spaces/suspended-projective-plane/simply-connected.md).
In the [product cases](../../../theorems/order-complex-product.md)
the fundamental group is the product of the groups of the factors,
so its abelianisation is still trivial. The
[fundamental group of $B$](../results/fundamental-group.md)
has the same abelianisation as that of $|P|$. This is its
first integral homology group. $\blacksquare$
