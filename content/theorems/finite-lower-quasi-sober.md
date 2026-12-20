---
name: Quasi-sobriety and finite lower Vietoris hyperspaces
kind: transfer
operator: finite-lower
clauses:
  - [~arg1.noetherian, ~arg1.quasi-sober, result.quasi-sober]
  - [~result.quasi-sober, arg1.quasi-sober]
status: lean
lean: TopologyByExample.FiniteLower.quasiSober_of_noetherian
lean_proof: >-
  ⟨fun h k ↦ @TopologyByExample.FiniteLower.quasiSober_of_noetherian X _ h k,
  fun h ↦ @TopologyByExample.FiniteLower.quasiSober_of_finiteLower X _ h⟩
---
## Statement

If $X$ is [Noetherian](../properties/noetherian.md) and
[quasi-sober](../properties/quasi-sober.md), its
[finite lower Vietoris hyperspace](../operators/finite-lower.md)
is quasi-sober. Conversely, quasi-sobriety of the hyperspace always
implies quasi-sobriety of $X$.

## Proof

*If $X$ is Noetherian and quasi-sober*, every nonempty closed subset
is a finite union of irreducible closed sets. Otherwise a minimal
counterexample under inclusion exists by the descending chain condition.
It is reducible, so it splits into two proper closed sets, each a finite
union of irreducible closed sets by minimality. This is a contradiction.
Taking a generic point from each member of the finite union gives a
finite set whose closure is that union. The
[finite generation criterion](finite-lower-quasi-sober-criterion.md)
gives quasi-sobriety of the hyperspace.

*If the hyperspace is quasi-sober*, the same criterion writes each
irreducible closed set in $X$ as a finite union of closures of
singletons. Irreducibility forces it to equal one of those closures,
so it has a generic point. $\blacksquare$
