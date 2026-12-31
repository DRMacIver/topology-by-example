---
name: "The real line with rational tips"
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.RationalTips.Point Unit"
  module: TopologyByExample.Spaces.RationalTips
forms:
  subject: the real line with rational tips
---
## Definition

Take a *ground point* $g_x$ for every $x\in\mathbb R$ and a *tip*
$t_q$ for every $q\in\mathbb Q$. Let $p$ be the projection onto the
[real line](../real-line/index.md) given by $p(g_x)=x$ and $p(t_q)=q$.
The open sets are
$$
  p^{-1}(V)\cup\{t_q:q\in T\},
$$
where $V$ is open in $\mathbb R$ and $T\subseteq\mathbb Q$ is arbitrary.
Thus each tip is isolated and every neighbourhood of $g_q$ contains $t_q$.

## Description

The [tips are dense](dense-isolated-points.md) and the ground points
are [closed](t-half.md). Every clopen set is determined by its trace on
the ground line, so the space is [connected](connected.md). Covers of
the ground line give both [paracompactness](paracompact.md) and a
[compact exhaustion](sigma-locally-compact.md). The projection itself
witnesses the [failure of pseudocompactness](pseudocompact.md).
