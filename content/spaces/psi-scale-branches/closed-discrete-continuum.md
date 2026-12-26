---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.PsiPartitions.Data.closed_discrete_of_ch
    lean_proof: "TopologyByExample.PsiPartitions.Data.closed_discrete_of_ch (TopologyByExample.PsiPartitions.branches TopologyByExample.PsiPartitions.Scale.exampleScale.graphs.codes) (TopologyByExample.PsiPartitions.Data.size_scale_codes TopologyByExample.PsiPartitions.Scale.exampleScale)"
  - axioms: [bounding-number-aleph-one, ~ch]
    value: false
    status: lean
    lean: TopologyByExample.PsiPartitions.Data.no_closed_discrete_continuum
    lean_proof: "TopologyByExample.PsiPartitions.Data.no_closed_discrete_continuum (TopologyByExample.PsiPartitions.branches TopologyByExample.PsiPartitions.Scale.exampleScale.graphs.codes) (TopologyByExample.PsiPartitions.Data.size_scale_codes TopologyByExample.PsiPartitions.Scale.exampleScale)"
---
The [family of traces](../../families/psi-spaces/results/scale-branches.md) has
size $\mathfrak b$, so the [cardinality of the space](../../families/psi-spaces/results/cardinality.md)
is $\mathfrak b$ as well.
Under the [continuum hypothesis](../../axioms/ch.md) this is $\mathfrak c$.
When [$\mathfrak b=\aleph_1$](../../axioms/bounding-number-aleph-one.md)
and the continuum hypothesis fails, $\mathfrak b<\mathfrak c$.
In the first case the [tips](../../families/psi-spaces/results/tips.md) give
a closed discrete set of size continuum. In the second even the entire
space has smaller cardinality. $\blacksquare$
