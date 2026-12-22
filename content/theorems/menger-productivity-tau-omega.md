---
name: Finite selection from γ-covers, τ-covers and ω-covers under Menger productivity
kind: general
status: lean
lean: TopologyByExample.CoverGames.MengerProductive.omega_of_gammaOmega
concerns:
  properties: [menger, omega-menger, lindelof, metrizable]
  operators: [product]
references:
  - source: spm-bulletin-04
    locator: '§4, Problem 4.2, pp. 4–5, entry (13, 15)'
    note: 'The implication from finite γ-to-ω selection to finite τ-to-ω selection for countable covers.'
---
## Statement

Assume products of separable metrizable [Menger](../properties/menger.md)
spaces are Menger, as in the [Miller model](miller-model-products.md).
Then on a [Lindelöf](../properties/lindelof.md)
[metrizable](../properties/metrizable.md) space the
[selection principle](selection-principles.md)
$S_{\mathrm{fin}}(\Gamma,\Omega)$ implies the $\omega$-Menger
property $S_{\mathrm{fin}}(\Omega,\Omega)$.

## Proof

The hypothesis $S_{\mathrm{fin}}(\Gamma,\Omega)$ implies the Menger property by
[forming increasing finite unions](menger-productivity-gamma-omega.md)
in each of a sequence of countable subcovers. By
[productivity](menger-productivity-omega.md), a metrizable Menger
space is $\omega$-Menger. $\blacksquare$

In particular, writing $\mathrm T$ for the open
[$\tau$-covers](tau-covers.md), the inclusions
$\Gamma\subseteq\mathrm T\subseteq\Omega$ give
$$
 S_{\mathrm{fin}}(\Omega,\Omega)\ \Longrightarrow\
 S_{\mathrm{fin}}(\mathrm T,\Omega)\ \Longrightarrow\
 S_{\mathrm{fin}}(\Gamma,\Omega).
$$
The theorem closes the cycle, so all three principles are equivalent
under the stated assumptions.
