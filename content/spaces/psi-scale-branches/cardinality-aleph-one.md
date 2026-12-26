---
value: independent
cases:
  - axioms: [bounding-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.PsiPartitions.Data.cardinality_aleph_one
    lean_proof: "TopologyByExample.PsiPartitions.Data.cardinality_aleph_one (TopologyByExample.PsiPartitions.branches TopologyByExample.PsiPartitions.Scale.exampleScale.graphs.codes) (TopologyByExample.PsiPartitions.Data.size_scale_codes TopologyByExample.PsiPartitions.Scale.exampleScale)"
  - axioms: [~bounding-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.PsiPartitions.Data.not_cardinality_aleph_one
    lean_proof: "TopologyByExample.PsiPartitions.Data.not_cardinality_aleph_one (TopologyByExample.PsiPartitions.branches TopologyByExample.PsiPartitions.Scale.exampleScale.graphs.codes) (TopologyByExample.PsiPartitions.Data.size_scale_codes TopologyByExample.PsiPartitions.Scale.exampleScale)"
---
The [family of traces](../../families/psi-spaces/results/scale-branches.md) has
size $\mathfrak b$, so the [cardinality of the space](../../families/psi-spaces/results/cardinality.md)
is $\mathfrak b$ as well.
Thus its cardinality is $\aleph_1$ precisely when
[$\mathfrak b=\aleph_1$](../../axioms/bounding-number-aleph-one.md). $\blacksquare$
