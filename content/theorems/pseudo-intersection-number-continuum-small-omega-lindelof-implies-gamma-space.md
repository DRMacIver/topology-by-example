---
name: Small ω-Lindelöf spaces have the γ property when $\mathfrak p=\mathfrak c$
kind: implication
hypotheses: [cardinality-less-than-c, omega-lindelof]
conclusion: gamma-space
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.of_small_of_p_eq_c
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Every [$\omega$-Lindelöf](../properties/omega-lindelof.md) space
of [size less than the continuum](../properties/cardinality-less-than-c.md)
has the [Gerlits–Nagy $\gamma$ property](../properties/gamma-space.md).

## Proof

The space has size below $\mathfrak p$, so the
[size criterion](omega-lindelof-below-pseudo-intersection-implies-gamma-space.md)
applies. $\blacksquare$
