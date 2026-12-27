---
name: 'Weak compact-boundedness under inducing surjections'
kind: general
concerns:
  properties: [weakly-compact-bounded]
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.induced_iff
---
## Statement

Let $f:X\to Y$ be a surjection inducing the topology on $X$.
Then $X$ is [weakly compact-bounded](../properties/weakly-compact-bounded.md)
if and only if $Y$ is.

## Proof

*From $X$ to $Y$.* Apply [preservation under continuous maps with dense image](weakly-compact-bounded-dense-images.md)
to the surjection $f$.

*From $Y$ to $X$.* Choose a right inverse $g:Y\to X$. Every open set in
$X$ has the form $f^{-1}[V]$ for $V$ open in $Y$, and $g^{-1}[f^{-1}[V]]=V$.
Thus $g$ is continuous with dense range. Apply the same preservation
result to $g$. $\blacksquare$
