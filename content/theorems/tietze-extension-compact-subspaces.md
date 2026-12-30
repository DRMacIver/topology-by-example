---
name: Tietze extension from compact subspaces of Tychonoff spaces
kind: general
concerns: {properties: [tychonoff-space, compact, normal]}
status: lean
lean: TopologyByExample.Independence.extends_from_compact
---
## Statement

Let $X$ be [Tychonoff](../properties/tychonoff-space.md) and
let $K\subseteq X$ be [compact](../properties/compact.md).
Suppose every continuous map from a closed subspace of a
[normal](../properties/normal.md) space into $Y$ extends over the
whole space. Then every continuous map $K\to Y$ extends over $X$.
In particular this applies to $Y=[0,1]^I$ for any set $I$.

## Proof

Embed $X$ in its Stone–Čech compactification $\beta X$. The image of
$K$ is compact and hence closed there. Apply the extension property in
the compact Hausdorff space $\beta X$ and restrict the resulting map
to $X$. For a cube use Tietze extension coordinate by coordinate. $\blacksquare$
