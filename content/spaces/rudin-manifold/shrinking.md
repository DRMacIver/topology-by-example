---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.RudinDiagonal.Original.shrinking_of_ch
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.RudinDiagonal.Original.not_shrinking
---
## Proof

*Assume [CH](../../axioms/ch.md).* The [plane charts](locally-n-euclidean.md)
give first countability, hence countable tightness. The surface is
[normal Hausdorff](normal-hausdorff.md),
[countably paracompact](countably-paracompact.md) and has
[countable extent](countable-extent.md). Since
[countable paracompactness implies countable metacompactness](../../theorems/countably-paracompact-implies-countably-metacompact.md)
and the two squares together have [cardinality $\mathfrak c$](cardinality-c.md),
the [shrinking theorem under CH](../../theorems/ch-countable-tightness-extent-shrinking.md)
applies.

*If the surface is shrinking.* Consider the function
$q:J\to M$ given by $q(x)=(x,-1/2)$. Every point of $M$ has a chart
meeting only countably many lower fibres, so that chart has countable
inverse image. For a closed set $S$, the closure of $q^{-1}(S)$ lies
in the lower trace $D(S\cap B)$ of $S$. The [normality argument](normal-hausdorff.md)
shows that disjoint closed sets have lower traces with countable
intersection. Since $J$ is second countable and all its nonempty
open sets are uncountable, the
[parameter bound for shrinking spaces](../../theorems/shrinking-countable-trace-bound.md)
gives $\mathfrak c=|J|\le\aleph_1$. This is CH. $\blacksquare$
