---
name: 'Sequential compactness of a compact fan'
kind: general
concerns:
  properties: [weakly-locally-compact, t2, sequentially-compact]
status: lean
lean: TopologyByExample.OstaszewskiFan.seqCompact_iff
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md) with
[compact neighbourhoods](../properties/weakly-locally-compact.md).
The [compact fan](compact-fan-quotient.md) over $X$ is
[sequentially compact](../properties/sequentially-compact.md) if and only
if its compactified base $X^*$ is sequentially compact.

## Proof

The [endpoints and apex](compact-fan-endpoints.md) form a closed copy
of $X^*$. If the fan is sequentially compact, a convergent subsequence
of any sequence in this copy has its limit there.

Conversely, if $X^*$ is sequentially compact, so is
[its product with the unit interval](product-sequentially-compact.md).
Lift a sequence in the fan to this product, take a convergent
subsequence, and apply the [quotient map](compact-fan-quotient.md).
$\blacksquare$
