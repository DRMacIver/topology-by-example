---
name: The Smyth powerdomain of a quasi-Polish space is quasi-Polish
kind: transfer
operator: smyth-powerdomain
rule: all-implies
property: quasi-polish
status: lean
lean: TopologyByExample.SmythPowerdomain.quasiPolish
lean_proof: TopologyByExample.SmythPowerdomain.quasiPolish h1
---
## Statement

If $X$ is [quasi-Polish](../properties/quasi-polish.md), then so is its
[Smyth powerdomain](../operators/smyth-powerdomain.md) $\mathcal P_S(X)$.

## Proof

A quasi-Polish space is [second countable](quasi-polish-implies-second-countable.md)
and [completely quasi-metrizable](quasi-polish-implies-completely-quasi-metrizable.md),
so it admits a [convergent strong Choquet strategy](completely-quasi-metrizable-implies-convergently-strongly-choquet.md).
Both [second countability](smyth-powerdomain-second-countable.md) and
[the existence of such a strategy](smyth-powerdomain-convergently-strongly-choquet.md)
pass to $\mathcal P_S(X)$. Since the powerdomain is
[T₀](smyth-powerdomain-t0.md), the
[game characterisation](second-countable-t0-convergently-strongly-choquet-implies-quasi-polish.md)
gives the result. $\blacksquare$
