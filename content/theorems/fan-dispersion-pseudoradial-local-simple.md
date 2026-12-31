---
name: Local simple connectivity in coherent pseudoradial spaces with fan tightness and countable dispersion
kind: implication
hypotheses: [r0, coherent, countable-fan-tightness, has-countable-dispersion-set, pseudoradial, locally-path-connected, semilocally-simply-connected]
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.DispersionFan.localSimple
lean_proof: "TopologyByExample.DispersionFan.localSimple (.inl h5) h7"
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[pseudoradial](../properties/pseudoradial.md)
[$R_0$](../properties/r0.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md),
then $X$ is [locally simply connected](../properties/locally-simply-connected.md).

## Proof

The $T_1$ Kolmogorov quotient inherits
[coherence](kolmogorov-quotient-coherent.md),
[fan tightness](kolmogorov-quotient-countable-fan-tightness.md),
[a countable dispersion set](kolmogorov-quotient-has-countable-dispersion-set.md),
[pseudoradiality](kolmogorov-quotient-pseudoradial.md),
[local path connectivity](kolmogorov-quotient-locally-path-connected.md)
and [semilocal simple connectivity](kolmogorov-quotient-semilocally-simply-connected.md).
It satisfies the [square factorisation condition](fan-dispersion-squares.md)
and is therefore [locally simply connected](square-factorisation-local-simple.md).
This property [passes back to $X$](kolmogorov-quotient-locally-simply-connected.md). $\blacksquare$
