---
name: Finite powers and countable deletions
kind: transfer
operator: cocountable-refinement
rule: iff-all
property: omega-lindelof
status: lean
lean: TopologyByExample.CocountableRefinement.omega_iff
---
## Statement

A space is [$\omega$-Lindelöf](../properties/omega-lindelof.md) if and
only if its [cocountable refinement](../operators/cocountable-refinement.md)
is $\omega$-Lindelöf.

## Proof

By the [finite power criterion](omega-lindelof-finite-powers.md) we
need only compare the two topologies on each finite power. Refine one
factor at a time. Taking the product of the remaining factors as the
second space in the [product equivalence](cocountable-refinement-product-lindelof.md)
shows that Lindelöfness is unchanged at each step. $\blacksquare$
