---
name: Countable products of quasi-metrizable spaces
kind: general
status: lean
lean: TopologyByExample.QuasiMetrizableSpace.pi
concerns:
  properties: [quasi-metrizable]
---
## Statement

A countable product of [quasi-metrizable](../properties/quasi-metrizable.md) spaces is quasi-metrizable.

## Proof

Index the factors by distinct natural numbers $i$. Truncate their distances at $1/(i+1)$ and take the supremum of the coordinate distances, with value zero for the empty product. Truncation and supremum preserve the triangle inequality. Each fixed coordinate is tested at full precision below its cap, giving two-sided separation and balls refining any basic cylinder. Conversely, for a fixed positive radius only finitely many coordinates have caps at least that large, so each ball is a neighbourhood in the product topology. $\blacksquare$
