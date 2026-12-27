---
name: 'Cardinality equal to $\aleph_1$ in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: cardinality-aleph-one
status: lean
lean: TopologyByExample.NowhereDenseRefinement.mk_eq
lean_proof: by rw [TopologyByExample.NowhereDenseRefinement.mk_eq]
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ has [cardinality equal to $\aleph_1$](../properties/cardinality-aleph-one.md)
if and only if $X$ does.

## Proof

The identity is a bijection from $X^\alpha$ to $X$, so their
cardinalities agree. $\blacksquare$
