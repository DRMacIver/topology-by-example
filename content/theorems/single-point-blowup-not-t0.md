---
name: The single-point indiscrete blow-up of a nonempty space is not T₀
kind: transfer
operator: single-point-blowup
clauses:
  - [~result.t0]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.SinglePointBlowUp.not_t0Space
---
## Statement

If $X$ is nonempty, then its [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ is not [T₀](../properties/t0.md).

## Proof

The blown-up point and its duplicate have the same image under the inducing retraction and are therefore distinct topologically indistinguishable points. $\blacksquare$
