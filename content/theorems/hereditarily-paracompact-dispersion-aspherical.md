---
name: Asphericity under hereditary paracompactness and countable dispersion
kind: implication
hypotheses: [hereditarily-paracompact, t1, has-countable-dispersion-set]
conclusion: aspherical
status: lean
lean: TopologyByExample.MonotoneLight.aspherical_of_dispersion
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$T_1$](../properties/t1.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is [aspherical](../properties/aspherical.md).

## Proof

For $n\ge 2$, represent a class of $\pi_n(X,x)$ by a map $f:I^n\to X$
sending the boundary to $x$. By
[light factorisation](hereditarily-paracompact-light-factorisation.md),
write $f=q\circ p$ with $p:I^n\to Y$ and $q:Y\to X$ continuous, $Y$
compact Hausdorff and the fibres of $q$ totally disconnected. Then $Y$
has [dimension at most one](light-map-countable-dispersion-dimension.md),
so it is [aspherical](weak-hausdorff-dimension-one-aspherical.md).

The boundary of $I^n$ is connected, and $p$ maps it into the single
fibre $q^{-1}(x)$. Thus $p$ is constant there and contracts relative to
the boundary. Composing the contraction with $q$ gives a based
nullhomotopy of $f$. $\blacksquare$
