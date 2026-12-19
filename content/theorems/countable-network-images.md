---
name: Countable networks from countably many continuous images
kind: general
concerns: {properties: [countable-network]}
status: lean
lean: TopologyByExample.CountableNetwork.of_iUnion_range
---
## Statement

Suppose $Y$ is covered by the images of countably many continuous maps
$f_i\colon X_i\to Y$ and each $X_i$ has a
[countable network](../properties/countable-network.md). Then $Y$
has a countable network.

## Proof

Take the images under $f_i$ of the members of a countable network
for $X_i$, for every $i$. The resulting family is countable.
If $y\in U$ with $U$ open, choose $i$ and $x$ with $f_i(x)=y$.
A network element containing $x$ inside $f_i^{-1}(U)$ has image
containing $y$ inside $U$. $\blacksquare$
