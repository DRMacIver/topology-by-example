---
name: Finite selection from γ-covers to ω-covers under Menger productivity
kind: general
status: lean
lean: TopologyByExample.CoverGames.MengerProductive.gammaOmega_iUnion
concerns:
  properties: [menger, omega-menger, metrizable, separable]
  operators: [product]
references:
  - source: tsaban-2011-selection-survey
    locator: 'Discussion following Problem 6.10, p. 9'
    note: 'The consistency question for finite unions of sets of reals.'
---
## Statement

Suppose the product of two separable metrizable
[Menger](../properties/menger.md) spaces is always Menger.
Let $X$ be a separable metrizable space. If each of countably many
subspaces of $X$ satisfies
[$S_{\mathrm{fin}}(\Gamma,\Omega)$](selection-principles.md),
then their union does as well.

## Proof

Each subspace is Lindelöf since $X$ is
[second countable](separable-metrizable-implies-second-countable.md).
To see that each summand is Menger, consider a sequence of open covers
of that summand. If one has a finite subcover, choose it and make empty
selections in every other row. Otherwise take a countable subcover in
each row and form the increasing sequence of its finite initial unions.
The unions in each row are proper, cover the summand and have infinitely
many distinct values. They form a
[$\gamma$-cover](gamma-and-omega-covers.md). Apply
$S_{\mathrm{fin}}(\Gamma,\Omega)$ and expand the finitely many chosen
unions back into members of each original cover. Together these
selections cover the summand.

Thus the [countable union theorem](menger-productivity-omega-unions.md)
makes the union $\omega$-Menger. Every open $\gamma$-cover is an
$\omega$-cover, so this suffices. $\blacksquare$
