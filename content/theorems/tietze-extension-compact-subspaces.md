---
name: Continuous maps from compact subspaces of Tychonoff spaces into Tietze extension spaces extend
kind: general
concerns: {properties: [tychonoff-space, compact, normal]}
status: lean
lean: TopologyByExample.Independence.extends_from_compact
---
## Statement

Let $Y$ be a space such that every continuous map from a closed subspace
of a [normal](../properties/normal.md) space into $Y$ extends
continuously over the whole space. Let $X$ be [Tychonoff](../properties/tychonoff-space.md) and
let $K\subseteq X$ be [compact](../properties/compact.md).
Then every continuous map $K\to Y$ extends
continuously over $X$.

## Proof

Embed $X$ in its
[Stone–Čech compactification](../glossary/stone-cech-compactification.md) $\beta X$. The image of
$K$ is compact and hence closed there. Apply the extension property in
the compact Hausdorff space $\beta X$ and restrict the resulting map
to $X$. $\blacksquare$

By the Tietze extension theorem in each coordinate, this applies to
$Y=[0,1]^I$ for any set $I$.
