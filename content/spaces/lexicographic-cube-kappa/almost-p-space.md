---
value: true
status: lean
lean: TopologyByExample.LexicographicCubeKappa.almostP
---
Every countable sequence of indices is bounded strictly below $\kappa$.
Indeed, the set of eventually constant strings has cardinality at most
$\mathfrak c$. There are $\kappa\le\mathfrak c$ choices of the start
of the constant tail, and by minimality of $\kappa$ there are at most
$\mathfrak c$ choices for any such initial segment. If a countable
sequence of indices were cofinal, truncating a string after each of
those indices and filling the rest with zeros would determine the string
by a sequence of eventually constant strings. This would bound the
[cardinality of the cube](cardinality-at-most-c.md) by
$\mathfrak c^{\aleph_0}=\mathfrak c$, a contradiction.

Given $x\in\bigcap_n U_n$ with each $U_n$ open, take a basic interval or
ray about $x$ in each $U_n$, allowing the whole space. For every endpoint
record the first coordinate where it differs from $x$. Choose an index
$\alpha$ strictly above all these coordinates. The strings agreeing with
$x$ below $\alpha$ form a convex set inside $\bigcap_n U_n$. Varying two
coordinates at or above $\alpha$ gives three such strings $a<b<c$.
Thus $[a,c]$ lies in the intersection and $(a,c)$ is nonempty.
$\blacksquare$
