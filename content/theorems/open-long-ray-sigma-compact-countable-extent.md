---
name: The open long ray times a σ-compact space has countable extent
kind: general
concerns: {properties: [sigma-compact, countable-extent]}
status: lean
lean: TopologyByExample.ChartShrinking.strip_extent
---
## Statement

Let $L$ be the [open long ray](../spaces/open-long-ray/index.md) and
$Y$ a [σ-compact](../properties/sigma-compact.md) space. Then $L\times Y$
has [countable extent](../properties/countable-extent.md).

## Proof

Choose a sequence $a_n$ decreasing to the deleted endpoint of $L$ and
cover $Y$ by countably many compact sets $K_m$. For every $n,m$, the set
$$
[a_n,\infty)\times K_m
$$
is countably compact. Indeed the first coordinates of any sequence in
this set are bounded above by some $b\in L$, since countably many countable
ordinals have countable supremum. The sequence therefore has a cluster
point in the compact product $[a_n,b]\times K_m$.

The resulting [countable cover by countably compact sets](countable-countably-compact-cover-implies-countable-extent.md)
gives countable extent. $\blacksquare$
