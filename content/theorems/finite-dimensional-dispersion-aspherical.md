---
name: Asphericity under finite dimension, symmetric specialisation and countable dispersion
kind: implication
hypotheses: [finite-dimensional, r0, has-countable-dispersion-set]
conclusion: aspherical
status: lean
lean: TopologyByExample.MonotoneLight.aspherical_of_dimension
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is [aspherical](../properties/aspherical.md).

## Proof

Pass to the Kolmogorov quotient $Z$. It is $T_1$ by symmetry of
specialisation and retains both
[finite dimension](kolmogorov-quotient-covering-dimension.md) and a
[countable dispersion set](kolmogorov-quotient-has-countable-dispersion-set.md).
It suffices to prove [asphericity for $Z$](kolmogorov-quotient-aspherical.md).

For $n\ge 2$, consider a map $f:I^n\to Z$ taking the boundary to a point
$z$. By [light factorisation](finite-dimensional-light-factorisation.md),
write $f=q\circ p$ through a compact Hausdorff space $Y$ with $q:Y\to Z$
having totally disconnected fibres. Then $Y$ has
[dimension at most one](light-map-countable-dispersion-dimension.md).
The boundary is connected and $p$ sends it into $q^{-1}(z)$, so $p$ is
constant there. Since $Y$ is [aspherical](weak-hausdorff-dimension-one-aspherical.md),
$p$ contracts relative to the boundary. Composing with $q$ contracts
$f$ relative to the boundary. $\blacksquare$
