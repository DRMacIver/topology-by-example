---
name: Testing Menger productivity on subsets of the real line
kind: general
concerns:
  properties: [menger, metrizable, separable]
  operators: [product]
status: lean
lean: TopologyByExample.CoverGames.mengerProductive_iff_real
---
## Statement

The following assertions are equivalent.

1. The product of any two [separable](../properties/separable.md)
   [metrizable](../properties/metrizable.md) [Menger](../properties/menger.md)
   spaces is Menger.
2. The product of any two Menger subsets of the real line is Menger.

## Proof

*From metrizable spaces to sets of reals.* Every subset of the real
line is separable and metrizable, so the first assertion gives the second.

*From sets of reals to metrizable spaces.* Let $X$ and $Y$ be metrizable
Menger spaces. Choose [continuous surjections](menger-real-surjection.md)
$A\to X$ and $B\to Y$ from Menger sets of reals. The second assertion
makes $A\times B$ Menger. The product of the surjections maps
$A\times B$ continuously onto $X\times Y$, which is therefore
[Menger](selection-countable-continuous-images.md). $\blacksquare$
