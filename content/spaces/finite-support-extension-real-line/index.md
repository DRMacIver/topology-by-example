---
name: "Finite support extension of the real line"
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.FiniteSupportExtension ℝ"
  module: TopologyByExample.Spaces.FiniteSupportPaths
forms:
  subject: "the finite support extension of the real line"
---
## Definition

Let $Y$ be a topological space. The finite support extension of $Y$ consists of the points of $Y$
together with a vertex $v_F$ for every finite set $F \subseteq Y$, including the empty set. Write
$\operatorname{supp}(y) = \{y\}$ and $\operatorname{supp}(v_F) = F$. A set $U$ is open when
$U \cap Y$ is open in $Y$ and, whenever $v_F \in U$, every point $p$ with
$\operatorname{supp}(p) \subseteq F$ lies in $U$.

Here $Y$ is the [real line](../real-line/index.md).

## Description

The space $Y$ embeds as an open subspace, and any two points have a common specialisation, the
vertex on the union of their supports; so the space is [ultraconnected](ultraconnected.md).

It contains a copy of $[0, 1]$, so it is [not anticompact](anticompact.md). The path along the real
interval from $0$ to $1$ and the path through the vertex $v_{\{0,1\}}$ are not homotopic relative
to their endpoints, so the space is [not simply connected](simply-connected.md).
