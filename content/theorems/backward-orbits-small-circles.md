---
name: 'Small circles under a map with dense backward orbits'
kind: general
concerns: {properties: [compact, metrizable, finite]}
status: lean
lean: TopologyByExample.circleAccumulation_eq_univ_of_backwardSaturation
---
## Statement

Let $f:X\to X$ be continuous and open with finite fibres on a metrizable
space. Let $K\subseteq X$ be compact, $f^{-1}(K)=K$, and suppose the
full backward orbit of every point of $K$ is dense in $K$. If one point
of $K$ has an embedded circle in each of its relative neighbourhoods,
then all do.

## Proof

The set of such points is closed in $K$, since a neighbourhood free of
circles supplies the same neighbourhood to all points in its interior.
The restriction $f:K\to K$ is closed by compactness and is open since
$f(V\cap K)=f(V)\cap K$ for any open $V\subseteq X$. Hence
[small circles pull back](finite-open-small-circles.md). Our closed
set contains the whole backward orbit of any of its points, and each
of these orbits is dense in $K$. $\blacksquare$
