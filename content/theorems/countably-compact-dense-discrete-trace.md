---
name: Every infinite countably tight compact Hausdorff space contains a small infinite countably compact subspace with dense isolated points
kind: general
concerns: {properties: [countably-compact, compact, t2, countable-tightness, dense-isolated-points]}
status: lean
lean: TopologyByExample.Independence.exists_discrete_trace
---
## Statement

Every infinite [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space of [countable tightness](../properties/countable-tightness.md)
contains an infinite [countably compact](../properties/countably-compact.md)
subspace $S$ of size at most $\mathfrak c$ with
[dense isolated points](../properties/dense-isolated-points.md) such that
$\overline S$ is the [Stone–Čech compactification](../glossary/stone-cech-compactification.md)
$\beta S$, by a homeomorphism fixing the points of $S$. If the space is
[zero-dimensional](../properties/zero-dimensional.md), one can also take
$S$ [ultranormal](../properties/ultranormal.md).

## Proof

Take a countably infinite discrete subset $D$ and apply the
[small subspace theorem](small-countably-compact-stone-cech.md).
For each $x\in D$ take an ambient open $U$ meeting $D$ just at $x$.
Then $U\cap\overline D\subseteq\overline{U\cap D}=\{x\}$, so $x$ is
isolated in the resulting space $D\subseteq S\subseteq\overline D$.
The set $D$ is dense in $S$, and $\overline S=\overline D$. $\blacksquare$
