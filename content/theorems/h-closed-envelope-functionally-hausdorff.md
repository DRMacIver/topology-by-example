---
name: 'The refined Stone–Čech product is functionally Hausdorff'
kind: transfer
operator: h-closed-envelope
clauses:
  - [result.functionally-hausdorff]
status: lean
lean: TopologyByExample.HClosedEnvelope.functionallyHausdorff
---
## Statement

For every $X$ the [refined Stone–Čech product](../operators/h-closed-envelope.md)
$E(X)$ is [functionally Hausdorff](../properties/functionally-hausdorff.md).

## Proof

In the original compact Hausdorff product two distinct points can be
separated by a continuous function to $[0,1]$. This function remains
continuous in the finer topology of $E(X)$. $\blacksquare$
