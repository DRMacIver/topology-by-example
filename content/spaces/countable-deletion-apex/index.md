---
name: Countable-deletion line with a dispersion apex
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CountableDeletionApex
  module: TopologyByExample.Spaces.CountableDeletionApex
forms:
  subject: the countable-deletion line with a dispersion apex
---
## Definition

Let $X = \mathbb{R} \cup \{p\}$ with $p \notin \mathbb{R}$. A set $U \subseteq X$ is open when
every real $x \in U$ has some $b > x$ such that all but countably many points of $[x, b)$ lie in
$U$, and, if $p \in U$, the complement $X \setminus U$ is countable.

## Description

[Countable sets are closed](countable-sets-closed.md), so convergent sequences are eventually
constant. Every neighbourhood of $p$ is dense, which makes the space [not
Hausdorff](t2.md) and [strongly connected](strongly-connected.md), while the rays $(-\infty, y)$
and $[y, \infty)$ separate any two real points of $X \setminus \{p\}$; thus $p$ is a [dispersion
point](has-dispersion-point.md). The space has [cardinality $\mathfrak{c}$](cardinality-c.md).
