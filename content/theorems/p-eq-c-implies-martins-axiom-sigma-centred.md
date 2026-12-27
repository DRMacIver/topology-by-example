---
name: '$\mathfrak{p} = \mathfrak{c}$ implies Martin’s axiom for $\sigma$-centred posets'
kind: general
status: lean
lean: TopologyByExample.SetTheory.martinsAxiomSigmaCentred_of_p_eq_c
axiom_implication:
  hypothesis: pseudo-intersection-number-continuum
  conclusion: martins-axiom-sigma-centred
references:
  - source: bell-1981-combinatorial-principle
    locator: Theorem 1.2
---
## Statement

If [the pseudo-intersection number equals the continuum](../axioms/pseudo-intersection-number-continuum.md),
then [Martin’s axiom for $\sigma$-centred posets](../axioms/martins-axiom-sigma-centred.md) holds.

## Proof

For every $\kappa<\mathfrak c$ the hypothesis gives $\kappa<\mathfrak p$.
[Bell’s theorem](bell-sigma-centred.md) therefore gives a filter meeting
any prescribed family of at most $\kappa$ open dense sets in a nonempty
$\sigma$-centred preorder. $\blacksquare$
