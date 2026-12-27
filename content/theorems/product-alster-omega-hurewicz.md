---
name: Alster factors and Hurewicz finite powers
kind: transfer
operator: product
clauses:
  - [~arg1.alster, ~arg2.omega-hurewicz, result.omega-hurewicz]
exchange: true
lean_proof: >-
  TopologyByExample.Alster.prod_omegaHurewicz
status: lean
lean: TopologyByExample.Alster.prod_omegaHurewicz
---
## Statement

If $X$ is [Alster](../properties/alster.md) and $Y$ is [Hurewicz in all finite powers](../properties/omega-hurewicz.md),
then $X\times Y$ is Hurewicz in all finite powers.
The same holds with the factors exchanged.

## Proof

For each positive integer $n$, the space $X^n$ is
[Alster](product-alster.md). Hence $X^n\times Y^n$ is
[Hurewicz](product-alster-hurewicz.md). Rearrange the coordinates to obtain
$(X\times Y)^n$. The zeroth power is a singleton. $\blacksquare$
