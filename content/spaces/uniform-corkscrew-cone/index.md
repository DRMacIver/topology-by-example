---
name: Uniform cone over the Tychonoff corkscrew
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UniformConeCorkscrew.Space
  module: TopologyByExample.Spaces.UniformCorkscrewCone
forms:
  subject: the uniform cone over the Tychonoff corkscrew
---
## Definition

Let $X$ be the [Tychonoff corkscrew](../tychonoff-corkscrew/index.md). The **uniform cone over $X$** is the set
$$C(X) = \{v\} \cup \bigl(X \times (0, 1]\bigr),$$
where the adjoined point $v$ is called the *apex*. A subset $U \subseteq C(X)$ is open if $U \cap \bigl(X \times (0, 1]\bigr)$ is open in the product topology on $X \times (0, 1]$ and, whenever $v \in U$, there is $\varepsilon > 0$ such that $X \times (0, \varepsilon) \subseteq U$. This collection contains $\emptyset$ and $C(X)$, is closed under arbitrary unions, and is closed under finite intersections (taking the minimum of the thresholds $\varepsilon$), so it defines a topology on $C(X)$.

Define the *height function* $h : C(X) \to [0, 1]$ by $h(v) = 0$ and $h(x, t) = t$. For each $x \in X$, the subset $\{x\} \times (0, 1]$ is the *spine* over $x$, and $X \times \{1\}$ is the *height-one copy* of $X$.

## Description

The uniform cone over the Tychonoff corkscrew is [regular](regular.md), [Hausdorff](t2.md), [injectively path connected](injectively-path-connected.md), [pseudocompact](pseudocompact.md), [countably metacompact](countably-metacompact.md), and of [second category](second-category.md), and has [cardinality $\mathfrak{c}$](cardinality-c.md).

Its closed height-one copy of the Tychonoff corkscrew prevents it from being [functionally Hausdorff](functionally-hausdorff.md) (and hence [completely regular](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md)), [countably paracompact](countably-paracompact.md), [metacompact](metacompact.md), or [first countable](first-countable.md). It is also [not locally connected](locally-connected.md), fails the [countable chain condition](countable-chain-condition.md), and is [not strongly connected](strongly-connected.md) because the height function is continuous and nonconstant.
