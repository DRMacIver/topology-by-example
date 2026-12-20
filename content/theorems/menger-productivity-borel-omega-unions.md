---
name: Countable additivity of finite Borel ω-selection under Menger productivity
kind: general
status: lean
lean: TopologyByExample.CoverGames.MengerProductive.borelOmega_iUnion
concerns:
  properties: [menger, omega-menger, separable, metrizable]
  operators: [product]
references:
  - source: tsaban-2011-selection-survey
    locator: 'Problem 6.11, p. 9'
    note: 'The consistency question about finite unions of sets of reals.'
---
## Statement

Suppose the product of any two separable metrizable
[Menger](../properties/menger.md) spaces is Menger.
If each member of a countable family of subspaces of $X$ satisfies
[finite Borel $\omega$-selection](borel-omega-menger-images.md)
$S_{\mathrm{fin}}(\mathcal B_\Omega,\mathcal B_\Omega)$, then so does
their union.

## Proof

Write $A=\bigcup_{i\in I} A_i$ and let
$f\colon A\to 2^{\mathbb N\times\mathbb N}$ be Borel. Each restriction
$f|_{A_i}$ is Borel. Indeed, the subsets of $A$ whose traces on $A_i$
are Borel form a $\sigma$-algebra containing the open sets of $A$.
This uses only the subspace topology on $A_i$.

By the [image criterion](borel-omega-menger-images.md), each $f(A_i)$
is [$\omega$-Menger](../properties/omega-menger.md), hence
[Menger](omega-menger-implies-menger.md). The common target is a
[metrizable countable power](countable-power-metrizable.md), after
reindexing the coordinates by $\mathbb N$. Thus the
[countable union theorem under productivity](menger-productivity-omega-unions.md)
makes $f(A)$ $\omega$-Menger, including when $I$ is empty.
Applying the image criterion to $A$ proves the assertion.
$\blacksquare$

In particular, the [assumptions giving Menger products](miller-menger-products.md)
suffice for finite Borel $\omega$-selection to pass to finite unions of
sets of reals. They give the required
[productivity among metrizable Menger spaces](menger-productivity-finite-products.md).
