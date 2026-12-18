---
name: "An asymmetric suspension of a space with vanishing Euler characteristic does not have vanishing Euler characteristic"
kind: transfer
operator: asymmetric-suspension
clauses:
  - [~arg1.euler-characteristic-zero, ~result.euler-characteristic-zero]
status: lean
lean: TopologyByExample.DecoratedSuspension.not_eulerCharacteristicZeroSpace
lean_proof: "fun h ↦ @TopologyByExample.DecoratedSuspension.not_eulerCharacteristicZeroSpace _ _ _ _ _ _ _ _ h"
---
## Statement

If $X$ has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md),
then [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ does not have vanishing Euler characteristic.

## Proof

Because $S_{\mathrm{asym}}(X)$ is homotopy equivalent to the
[two-pole extension](../operators/two-pole-extension.md) $S(X)$, they have the same
rational Betti numbers and Euler characteristic. Since $S(X)$
[does not have vanishing Euler characteristic](two-pole-extension-not-euler-characteristic-zero.md)
when $\chi(X) = 0$, neither does $S_{\mathrm{asym}}(X)$. $\blacksquare$
