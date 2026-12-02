---
name: Diamond implies the continuum hypothesis
kind: general
status: lean
lean: TopologyByExample.OrdinalCombinatorics.Diamond.continuum_hypothesis
axiom_implication:
  hypothesis: diamond
  conclusion: ch
---
## Statement

[Diamond](../axioms/diamond.md) implies the [continuum hypothesis](../axioms/ch.md).

## Proof

Fix a diamond sequence and an injection of $\mathbb N$ into a bounded subset of
$\omega_1$. Every subset of this image is guessed in full at a stage beyond its
bound: intersect its stationary set of correct guesses with the final club of
stages above that bound. Distinct subsets require distinct guesses. Thus
$2^{\aleph_0}\leq\aleph_1$. Cantor's theorem gives the reverse inequality.
$\blacksquare$
