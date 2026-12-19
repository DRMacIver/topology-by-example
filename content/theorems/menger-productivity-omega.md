---
name: Menger productivity and selection from ω-covers
kind: general
concerns:
  properties: [menger, omega-menger, metrizable, separable]
  operators: [product]
status: lean
lean: TopologyByExample.CoverGames.MengerProductive.omega_iff
---
## Statement

Suppose the product of any two separable metrizable
[Menger](../properties/menger.md) spaces is Menger. Equivalently, it
suffices to assume this for [sets of reals](menger-productivity-real.md).

Then a metrizable space $X$ is
[$\omega$-Menger](../properties/omega-menger.md) if and only if it is
Menger.

## Proof

*From Menger to $\omega$-Menger.* A metrizable Menger space is
[Lindelöf](menger-implies-lindelof.md) and hence
[separable](lindelof-metrizable-implies-separable.md).
Every finite power $X^n$ is Menger by induction. The zeroth power is a
singleton. For the induction step apply the hypothesis to $X$ and
$X^n$, using that finite products preserve
[separability](product-separable.md) and
[metrizability](product-metrizable.md). The
[finite-power criterion](omega-selection-powers.md) gives the
$\omega$-Menger property of $X$.

*From $\omega$-Menger to Menger.* The same criterion applied to
the first power gives the Menger property. $\blacksquare$
