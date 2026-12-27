---
name: "Disjoint sums with countably many regular open sets"
kind: transfer
operator: sum
rule: iff-all
property: countably-many-regular-open-sets
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.sum_iff
---
## Statement

The sum $X\sqcup Y$ has [countably many regular open sets](../properties/countably-many-regular-open-sets.md)
if and only if both summands have the property.

## Proof

An open subspace inherits the condition, which proves necessity.
For sufficiency, take a [finite cover by irreducible components](finite-regular-open-algebra.md)
in each summand. The two covers together form a finite irreducible cover
of the sum. A disjoint family of nonempty open sets has at most one
member meeting each piece, so it is finite. $\blacksquare$
