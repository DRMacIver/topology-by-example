---
name: Countable π-weight and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: countable-pi-weight
status: lean
lean: TopologyByExample.KolmogorovQuotient.countablePiWeight_iff
---
## Statement

A space has [countable $\pi$-weight](../properties/countable-pi-weight.md) if and only if its
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) does.

## Proof

Let $q:X\to X_0$ be the quotient map. It is open, continuous and surjective, and every open set
of $X$ is the preimage of its image. Hence $q$ carries a countable $\pi$-base of $X$ to one of
$X_0$, and the preimages of the members of a countable $\pi$-base of $X_0$ form one of $X$.
$\blacksquare$
