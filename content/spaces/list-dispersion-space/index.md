---
name: Countable list space with a dispersion point
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ListDispersion.Space
  module: TopologyByExample.Spaces.General.Bundle02
forms:
  subject: the countable list space with a dispersion point
---
## Definition

Let $L$ be the set of finite lists of finite words over $\mathbb{N}$, and let $X = L \cup \{e\}$ for one extra point $e$; write $p \in L$ for the empty list. The *shift* $\sigma : X \to X$ deletes the first word of a nonempty list, and interchanges $p$ and $e$. Fix an injection $\iota : X \to \mathbb{N}$. The *code* $c(x) \in \mathbb{N}^{\mathbb{N}}$ of a point $x$ is the first word of $x$ (empty for $p$ and $e$) followed by the constant sequence with value $\iota(x)$; distinct points have distinct codes.

For $x \in X$ and $m \in \mathbb{N}$, the *window* $W(x, m)$ is the set of points $y$ such that, for every $i < m$ with $\sigma^i(x) \neq p$, also $\sigma^i(y) \neq p$ and the codes of $\sigma^i(y)$ and $\sigma^i(x)$ agree in their first $m$ terms. A set $U \subseteq X$ is open when it contains a window around each of its points. Each window is open, and the windows form a countable base.

## Description

The space is countable, [T₁](t1.md) and [second countable](second-countable.md), and $p$ is a [dispersion point](has-dispersion-point.md). The shift is a continuous map with no fixed point, so the space [lacks the fixed-point property](fixed-point-property.md). It is [not Hausdorff](t2.md) and [not countably paracompact](countably-paracompact.md).
