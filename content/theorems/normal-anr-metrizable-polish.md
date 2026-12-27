---
name: Metrizable absolute neighbourhood retracts for normal spaces are Polish
kind: general
concerns: {properties: [normal, t1, metrizable, countable-chain-condition, second-countable, completely-metrizable, polish]}
status: lean
lean: TopologyByExample.IsNormalANR.polish
---
## Statement

Every [metrizable](../properties/metrizable.md)
[absolute neighbourhood retract for normal spaces](normal-anr-extensor.md)
is [Polish](../properties/polish.md).

## Proof

Such a space $Y$ has the [countable chain condition](normal-anr-countable-chain.md)
and a [σ-locally finite base](metrizable-implies-sigma-locally-finite-base.md).
Together these imply [second countability](countable-chain-condition-sigma-locally-finite-base-implies-second-countable.md).

Choose any compatible metric and embed $Y$ densely in its completion
$K$. The diagonal of $K$ is a $G_\delta$ since it is closed in the
metric space $K\times K$. Hence the [graph criterion](normal-anr-gdelta-graph.md)
makes the image of $Y$ a $G_\delta$ in $K$. A $G_\delta$ subspace
of a complete metric space is [completely metrizable](../properties/completely-metrizable.md).
$\blacksquare$
