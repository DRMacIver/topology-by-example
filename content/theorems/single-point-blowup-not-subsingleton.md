---
name: The single-point indiscrete blow-up of a nonempty space is not a subsingleton
kind: transfer
operator: single-point-blowup
clauses:
  - [~result.subsingleton]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.SinglePointBlowUp.not_subsingleton
---
## Statement

If $X$ is nonempty, then its [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ has at least two points.

## Proof

The chosen basepoint and its adjoined duplicate are distinct points of $\operatorname{BlowUp}_1(X)$. $\blacksquare$
