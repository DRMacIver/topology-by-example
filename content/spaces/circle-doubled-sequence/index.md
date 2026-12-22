---
name: Circle with a doubled convergent sequence
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CircleDoubledSequence
  module: TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
forms:
  subject: the circle with a doubled convergent sequence
---
## Definition

Let $S^1 = \{z \in \mathbb{C} : |z| = 1\}$ be the [circle](../circle/index.md), and for each $n \in \mathbb{N}$ put $q_n = e^{i / (n + 4)} \in S^1$, so $(q_n)$ is a sequence of distinct points in the open right semicircle $\{z \in S^1 : \operatorname{Re} z > 0\}$ converging to $1$. Form the disjoint union
$$X = S^1 \sqcup \{t_n : n \in \mathbb{N}\},$$
writing $\pi : X \to S^1$ for the projection with $\pi(z) = z$ ($z \in S^1$) and $\pi(t_n) = q_n$. A subset $U \subseteq X$ is open if and only if:

1. for every $z \in S^1 \cap U$, there is $\varepsilon > 0$ such that every $y \in X$ with $|\pi(y) - z| < \varepsilon$ belongs to $U$, except possibly $y = t_n$ when $z = q_n$; and
2. for every $n \in \mathbb{N}$ with $t_n \in U$, there is $\varepsilon > 0$ such that every $y \in X \setminus \{q_n\}$ with $|\pi(y) - q_n| < \varepsilon$ belongs to $U$.

This family contains $\emptyset$ and $X$ and is closed under arbitrary unions and finite intersections, defining the **circle with a doubled convergent sequence**.

## Description

The circle with a doubled convergent sequence is [T₁](t1.md), [compact](compact.md), [not strongly connected](strongly-connected.md), [injectively path connected](injectively-path-connected.md), [locally path connected](locally-path-connected.md), and [not locally injectively path connected](locally-injectively-path-connected.md).

Because it is locally path connected and not locally injectively path connected, it is not Hausdorff (since [Hausdorff locally path-connected spaces are locally injectively path connected](../../theorems/hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md)), hence fails all separation axioms from Hausdorff upward. Because it is compact, it is paracompact and countably metacompact; because it is nontrivial and injectively path connected, it is path connected, locally connected, connected, and neither biconnected, scattered, nor totally path disconnected.
