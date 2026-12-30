---
name: σ-discrete R₀ spaces are aspherical
kind: implication
hypotheses: [sigma-discrete, r0]
conclusion: aspherical
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.aspherical
---
## Statement

Every [σ-discrete](../properties/sigma-discrete.md)
[R₀](../properties/r0.md) space is
[aspherical](../properties/aspherical.md).

## Proof

Let $f\colon[0,1]^n\to X$ represent an element of $\pi_n(X,x)$,
where $n\ge 2$, so $f$ sends the boundary to $x$. Each point of
the cube can be joined to a corner by a line segment. Hence each
value of $f$ is [indistinguishable from $x$](sigma-discrete-r0-path-endpoints.md).

Set $H(0,z)=f(z)$ and $H(t,z)=x$ for $t>0$. The inverse image of
each open set is either empty or the entire domain, so $H$ is
continuous. This homotopy fixes the boundary and deforms $f$ to
the constant map at $x$. $\blacksquare$
