---
name: Hurewicz finite powers and inducing maps with closed range
kind: general
concerns: {properties: [omega-hurewicz]}
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaHurewicz.of_isInducing
---
## Statement

Let $f:X\to Y$ induce the topology of $X$, and suppose $f(X)$ is closed in $Y$.
If $Y$ has [the Hurewicz property in all finite powers](../properties/omega-hurewicz.md), then so does $X$.

## Proof

For each finite $k$, the coordinate map $f^k:X^k\to Y^k$ induces
the product topology and has closed range $f(X)^k$. Apply
[the result for the Hurewicz property](hurewicz-inducing-closed-range.md)
to this map. $\blacksquare$
