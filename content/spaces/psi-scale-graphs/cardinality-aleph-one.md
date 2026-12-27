---
value: independent
cases:
  - axioms: [bounding-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.PsiPartitions.Data.cardinality_aleph_one
    lean_proof: "TopologyByExample.PsiPartitions.Data.cardinality_aleph_one TopologyByExample.PsiPartitions.Scale.exampleScale.graphs TopologyByExample.CardinalCharacteristics.cardinal_boundingIndex"
  - axioms: [~bounding-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.PsiPartitions.Data.not_cardinality_aleph_one
    lean_proof: "TopologyByExample.PsiPartitions.Data.not_cardinality_aleph_one TopologyByExample.PsiPartitions.Scale.exampleScale.graphs TopologyByExample.CardinalCharacteristics.cardinal_boundingIndex"
---
The [family of traces](../../families/psi-spaces/results/scale-graphs.md) has
size $\mathfrak b$, so the [cardinality of the space](../../families/psi-spaces/results/cardinality.md)
is $\mathfrak b$ as well.
Thus its cardinality is $\aleph_1$ precisely when
[$\mathfrak b=\aleph_1$](../../axioms/bounding-number-aleph-one.md). $\blacksquare$
