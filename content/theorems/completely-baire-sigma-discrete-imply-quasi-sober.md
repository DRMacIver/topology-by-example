---
name: Completely Baire σ-discrete spaces are quasi-sober
kind: implication
hypotheses: [completely-baire, sigma-discrete]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.CompletelyBaire.quasiSober_of_sigmaDiscrete
---
## Statement

Every [completely Baire](../properties/completely-baire.md)
[σ-discrete](../properties/sigma-discrete.md) space is
[quasi-sober](../properties/quasi-sober.md).

## Proof

Every irreducible closed set $F$ contains a
[nonempty relatively open set with a generic point](completely-baire-sigma-discrete-open-generic.md).
That open set is dense in $F$ by irreducibility, so its generic point
is generic for $F$. $\blacksquare$
