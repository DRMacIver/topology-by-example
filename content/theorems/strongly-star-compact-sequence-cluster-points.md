---
name: Cluster points of sequences with infinite image
kind: general
concerns: {properties: [strongly-star-compact, t2, countably-compact]}
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.exists_cluster_of_infinite_image
---
## Statement

Let $f:X\to Y$ be continuous, with $X$
[strongly star-compact](../properties/strongly-star-compact.md)
and $Y$ [Hausdorff](../properties/t2.md). If the sequence $(f(x_n))$
takes infinitely many distinct values, then $(x_n)$ has a cluster
point in $X$.

## Proof

Otherwise every point has a neighbourhood containing $x_n$ for only
finitely many indices $n$. The family $(\{x_n\})_n$ is then locally
finite, so its members have
[only finitely many distinct images](strongly-star-compact-locally-finite-images.md)
under $f$. These images are the singletons $\{f(x_n)\}$, a contradiction.
$\blacksquare$
