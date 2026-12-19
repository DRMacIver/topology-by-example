---
value: true
status: lean
lean: TopologyByExample.CornerCube.fixedPointProperty
---
Every countable ordinarily closed subset remains closed. Indeed, its
coordinate values form a countable set and its intersection with any
ordinary neighbourhood of $b$ is countable.

Let $f$ be a continuous self-map and $F$ an ordinarily closed set.
Suppose $x_n$ converges ordinarily to $x$ and $f(x_n)\in F$ for every
$n$. By compactness in the ordinary topology some subsequence of the
images converges ordinarily to a point of $F$. Its terms and their
limit form a countable ordinarily closed set $K\subseteq F$. Thus
$f^{-1}(K)$ is closed in the modified topology, hence ordinarily closed.
It contains a subsequence of $x_n$, so contains $x$.

Thus $f^{-1}(F)$ is ordinarily closed by metrizability. The map $f$
is ordinarily continuous and has a fixed point by Brouwer's theorem.
$\blacksquare$
