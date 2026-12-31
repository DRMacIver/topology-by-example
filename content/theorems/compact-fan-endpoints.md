---
name: 'The endpoints of a compact fan recover the compactified base'
kind: general
concerns:
  properties: [compact, weakly-locally-compact, t2]
status: lean
lean: TopologyByExample.OstaszewskiFan.endpoints
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md) with
[compact neighbourhoods](../properties/weakly-locally-compact.md).
In the [compact fan](compact-fan-quotient.md) the apex and the outer
endpoints $(x,1)$ form a closed copy of the
[one-point compactification](../operators/one-point-compactification.md) $X^*$.

## Proof

For the [quotient map](compact-fan-quotient.md) $q$, the restriction
$x\mapsto q(x,1)$ is continuous and injective on $X^*$. It sends
$\infty$ to the apex. Since the domain is compact and the fan
Hausdorff, it is a closed embedding. $\blacksquare$
