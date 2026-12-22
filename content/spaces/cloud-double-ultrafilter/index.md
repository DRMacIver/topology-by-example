---
name: "Semiregular cloud extension of the doubled ultrafilter space"
construction: base
lean:
  type: TopologyByExample.Clouds.D
  module: TopologyByExample.Spaces.Clouds
forms:
  subject: the semiregular cloud extension of the doubled ultrafilter space
---
## Definition

Let $D$ be the [space obtained from $\beta\mathbb{N}$ by doubling a free ultrafilter](../double-ultrafilter/index.md). The underlying set is $D \sqcup (D \times \mathbb{R})$. A set $U$ is open if $U \cap D$ is open in $D$ and, for every $x \in U \cap D$, all but countably many of the points $(x, r)$ with $r \in \mathbb{R}$ belong to $U$. In particular the points $(x, r)$ are isolated.

## Description

The space is [T₁](t1.md), [semiregular](semiregular.md), and [sequentially discrete](sequentially-discrete.md), yet [not coherent](coherent.md) and [not Hausdorff](t2.md).
