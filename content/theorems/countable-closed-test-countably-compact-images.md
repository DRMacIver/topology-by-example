---
name: Countable compactness of images under the countable closed set test
kind: general
concerns:
  properties: [compact, countably-compact, countable, sequential, unique-sequential-limits]
status: lean
lean: TopologyByExample.isCountablyCompact_image_of_countable_closed_preimages
---
## Statement

Suppose $X$ is [sequential](../properties/sequential.md) with
[unique sequential limits](../properties/unique-sequential-limits.md)
and $f\colon Y\to X$ has closed inverse images of all countable closed
sets. For every compact $K\subseteq Y$, its image $f(K)$ is
[countably compact](../properties/countably-compact.md).

## Proof

Suppose a countable open cover of $f(K)$ has no finite subcover.
Choose a point outside the first $n$ members for each $n$. Their set
$D$ is infinite, since each point belongs to a cover member. Each
member contains only finitely many of the chosen points. Uniqueness
of limits for constant sequences gives $T_1$, so $D$ has no
accumulation point in $f(K)$.

Since $f(K)$ is [closed](countable-closed-test-compact-images.md),
$D$ has no accumulation point in $X$. Thus $D$ is closed and
discrete. The restriction of $f$ to $f^{-1}(D)$ is continuous,
since every closed subset of $D$ is countable and closed in $X$.
Its image of the compact set $K\cap f^{-1}(D)$ is $D$, contradicting
the infinitude and discreteness of $D$. $\blacksquare$
