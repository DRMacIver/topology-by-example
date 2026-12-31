---
name: 'Sequentiality of pseudoradial hereditarily paracompact locally Hausdorff spaces of countable tightness'
kind: implication
hypotheses: [hereditarily-paracompact, countable-tightness, pseudoradial, locally-hausdorff]
conclusion: sequential
status: lean
lean: TopologyByExample.SequentialTraces.local_hausdorff
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[locally Hausdorff](../properties/locally-hausdorff.md) [pseudoradial](../properties/pseudoradial.md)
space of [countable tightness](../properties/countable-tightness.md) is
[sequential](../properties/sequential.md).

## Proof

Let $C$ be a closed separable subspace. It inherits hereditary
paracompactness, so it is
[hereditarily Lindelöf](separable-hereditarily-paracompact-implies-hereditarily-lindelof.md).
As a locally Hausdorff hereditarily Lindelöf space, $C$ has
[$G_\delta$ points](hereditarily-lindelof-locally-hausdorff-implies-gdelta-points.md).
Use $G=\{x\}$ at each $x\in C$. Apply the
[transfinite limit test](pseudoradial-separable-gdelta-test.md).
$\blacksquare$
