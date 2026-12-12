---
name: Binary products of spaces with separable metrizable compressions have separable metrizable compressions
kind: transfer
operator: product
clauses:
  - [~arg1.separable-compression, ~arg2.separable-compression, result.separable-compression]
status: lean
lean: TopologyByExample.SeparableCompression.prod
---
## Statement

Binary products of spaces with separable metrizable compressions have separable metrizable compressions.

## Proof

Take the product of the coarser topologies. Each basic open set in this
product is open in the original product. A countable product of separable
metrizable spaces is again separable and metrizable. $\blacksquare$
