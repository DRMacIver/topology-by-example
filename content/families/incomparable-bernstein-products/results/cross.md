---
name: 'No variation between different factors'
order: 4
status: lean
lean: TopologyByExample.BernsteinCross.constant_of_ne
---
## Statement

If $i\ne j$, every continuous map $f:G_i\to G_j$ is constant.

## Proof

In the [affine formula](affine.md), a nonzero $q$ would give
$x=(f(x)-f(0))/q\in G_j$ for every $x\in G_i$, contradicting
incomparability. $\blacksquare$
