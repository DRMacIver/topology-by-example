---
name: 'Sequentiality of pseudoradial hereditarily paracompact $R_1$ spaces of countable tightness'
kind: implication
hypotheses: [hereditarily-paracompact, countable-tightness, pseudoradial, r1]
conclusion: sequential
status: lean
lean: TopologyByExample.SequentialTraces.r1
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$R_1$](../properties/r1.md) [pseudoradial](../properties/pseudoradial.md)
space of [countable tightness](../properties/countable-tightness.md) is
[sequential](../properties/sequential.md).

## Proof

Let $C$ be a closed separable subspace. It inherits hereditary
paracompactness, so it is
[hereditarily Lindelöf](separable-hereditarily-paracompact-implies-hereditarily-lindelof.md).
The [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of $C$ is Hausdorff and hereditarily Lindelöf. Its points are
[$G_\delta$](t2-hereditarily-lindelof-implies-gdelta-points.md).
Pull back the singleton of the class of $x$ to obtain a relative
$G_\delta$ set consisting of all points indistinguishable from $x$. Apply the
[transfinite limit test](pseudoradial-separable-gdelta-test.md).
$\blacksquare$
