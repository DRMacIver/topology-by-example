---
name: 'Cardinality equal to $\mathfrak c$ in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: cardinality-c
status: lean
lean: TopologyByExample.NowhereDenseRefinement.mk_eq
lean_proof: by rw [TopologyByExample.NowhereDenseRefinement.mk_eq]
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ has [cardinality equal to $\mathfrak c$](../properties/cardinality-c.md)
if and only if $X$ does.

## Proof

The identity is a bijection from $X^\alpha$ to $X$, so their
cardinalities agree. $\blacksquare$
