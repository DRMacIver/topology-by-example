---
name: Product of the pathless circle limit and its diagonal quotient
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.PathlessQuotient.Space
  module: TopologyByExample.Spaces.PathlessQuotient
forms:
  subject: the product of the pathless circle limit and its diagonal quotient
---
## Definition

Let $P$ be the [pathless circle limit](../pathless-circle-limit/index.md), a non-metrizable,
first-countable, separable, locally connected, totally path-disconnected compact Hausdorff continuum
of cardinality $\mathfrak{c}$. Let $Q = (P \times P) / \Delta_P$ be the quotient space obtained from
$P \times P$ by collapsing the closed diagonal $\Delta_P = \{(p, p) : p \in P\}$ to a single point
$q_\Delta$. The space is the product
$$
X = Q \times P.
$$

## Description

Since $P \times P$ is compact Hausdorff and $\Delta_P$ is closed, $Q$ is compact Hausdorff, and so is
$X = Q \times P$ ([compact](compact.md) and [Hausdorff](t2.md)). As a continuous image of the
separable, connected, locally connected space $(P \times P) \times P$, $X$ is
[separable](separable.md), [connected](connected.md), and
[locally connected](locally-connected.md). Any nonconstant path in $Q$ would restrict to a
nonconstant path inside the open complement $Q \setminus \{q_\Delta\} \cong (P \times P) \setminus
\Delta_P$, contradicting the total path-disconnectedness of $P$; hence both $Q$ and $X$ are
[totally path disconnected](totally-path-disconnected.md). Because the quotient map
$(P \times P) \times P \to X$ is a closed continuous surjection from a first-countable space, $X$ is
[Fréchet–Urysohn](frechet-urysohn.md). However, $Q$ is [not first countable](first-countable.md) at
$q_\Delta$ (a countable neighbourhood base at $q_\Delta$ would make $\Delta_P$ a $G_\delta$ subset of
$P \times P$, forcing $P$ to be metrizable by Šneider's theorem), so neither is $X$. Because $Q$ is
not perfectly normal and $P$ is first countable and contains nontrivial convergent sequences, $X$ is
[not completely normal](completely-normal.md) by Katětov's theorem. Its cardinality is
[continuum](cardinality-c.md).
