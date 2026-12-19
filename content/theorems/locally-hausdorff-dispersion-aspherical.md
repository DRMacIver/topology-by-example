---
name: Asphericity under local Hausdorffness and countable dispersion
kind: implication
hypotheses: [locally-hausdorff, has-countable-dispersion-set]
conclusion: aspherical
status: lean
lean: TopologyByExample.MonotoneLight.aspherical_of_locallyHausdorff
---
## Statement

Every [locally Hausdorff](../properties/locally-hausdorff.md) space
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [aspherical](../properties/aspherical.md).

## Proof

Let $f:I^n\to X$ represent a class of $\pi_n(X,x)$ with $n\ge 2$.
Use [light factorisation](locally-hausdorff-light-factorisation.md) to
write $f=q\circ p$ through a compact Hausdorff space $Y$ with $q:Y\to X$
having totally disconnected fibres. As $X$ is $T_1$, countable dispersion
gives [dimension at most one](light-map-countable-dispersion-dimension.md)
for $Y$.

The boundary of $I^n$ is connected and $p$ sends it into $q^{-1}(x)$.
It follows that $p$ is constant on the boundary. By
[asphericity of $Y$](weak-hausdorff-dimension-one-aspherical.md), $p$
contracts relative to the boundary. Composing this homotopy with $q$
shows that the given class is trivial. $\blacksquare$
