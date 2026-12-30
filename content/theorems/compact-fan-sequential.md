---
name: 'Sequentiality of a compact fan'
kind: general
concerns:
  properties: [weakly-locally-compact, t2, sequential]
status: lean
lean: TopologyByExample.OstaszewskiFan.sequential_iff
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md) with
[compact neighbourhoods](../properties/weakly-locally-compact.md).
The [compact fan](compact-fan-quotient.md) over $X$ is
[sequential](../properties/sequential.md) if and only if its compactified
base $X^*$ is sequential.

## Proof

Sequentiality passes to [closed subspaces](closed-subspace-sequential.md)
and hence to the [endpoints and apex](compact-fan-endpoints.md).

Conversely, if $X^*$ is sequential, so is
[its product with the unit interval](product-sequential-locally-compact-t2.md).
The fan is [a quotient of this product](compact-fan-quotient.md).
A sequentially closed set in the fan has sequentially closed inverse
image, which is then closed. The quotient topology makes the original
set closed. $\blacksquare$
