---
name: Distinct late fibres obstruct a contraction
kind: general
concerns: {properties: [t2, contractible, weakly-contractible]}
status: lean
lean: TopologyByExample.FibreHomotopy.no_contraction
---
## Statement

Under the [late fibre hypotheses](homotopies-preserve-late-fibres.md)
suppose also that the filter is proper and, for each $i$, eventually
$a_j\ne a_i$ as $j$ varies. Then $X$ is
[not contractible](../properties/contractible.md).

## Proof

A contraction would have to [preserve](homotopies-preserve-late-fibres.md)
two distinct nonempty fibres simultaneously. At its last time the
constant value would belong to both. $\blacksquare$
