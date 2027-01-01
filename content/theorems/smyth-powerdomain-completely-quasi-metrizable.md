---
name: Complete quasi-metrizability of the Smyth powerdomain
kind: transfer
operator: smyth-powerdomain
rule: all-implies
property: completely-quasi-metrizable
status: lean
lean: TopologyByExample.SmythPowerdomain.completelyQuasiMetrizable
lean_proof: TopologyByExample.SmythPowerdomain.completelyQuasiMetrizable h1
---
## Statement

If $X$ is [completely quasi-metrizable](../properties/completely-quasi-metrizable.md),
so is its [Smyth powerdomain](../operators/smyth-powerdomain.md)
$\mathcal P_S(X)$.

## Proof

The space $X$ admits a [compatible quasi-metric](completely-quasi-metrizable-implies-quasi-metrizable.md)
and a [convergent strong Choquet strategy](completely-quasi-metrizable-implies-convergently-strongly-choquet.md).
Both [quasi-metrizability](smyth-powerdomain-quasi-metrizable.md) and
[the existence of such a strategy](smyth-powerdomain-convergently-strongly-choquet.md)
pass to $\mathcal P_S(X)$. Together they give
[complete quasi-metrizability](quasi-metrizable-convergently-strongly-choquet-implies-completely-quasi-metrizable.md).
$\blacksquare$
