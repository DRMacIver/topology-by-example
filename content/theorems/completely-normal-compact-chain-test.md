---
name: 'Compact neighbourhoods controlling all simultaneous limits'
kind: general
concerns:
  properties: [completely-normal, locally-compact, countable-tightness, t-d, countable-dimensional, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.Alpha.NormalLimits.capture
---
## Statement

Let $X$ be [locally compact](../properties/locally-compact.md) and
[completely normal](../properties/completely-normal.md), and suppose
the generic points of each singleton closure, that is, the points with
the same closure as the singleton, form a relative $G_\delta$.
For each $x$ and each [ultrafilter](../glossary/filter-and-ultrafilter.md) $p$
converging to $x$ there are decreasing compact sets $K_n\in p$ such
that for every open neighbourhood $U$ of $x$, some $K_n$ contains
no limit of $p$ outside $U$.

## Proof

In fact, given any neighbourhood $D$ of $x$, we can choose the
$K_n$ to be neighbourhoods of $x$ inside $D$, independently of $p$.
Write $y\le z$ if $y\in\overline{\{z\}}$. Choose the
[neighbourhoods $V_n$ on the chain below $x$](completely-normal-specialization-chains.md).
By local compactness take a compact neighbourhood $K_0$ in $D$,
then $K_{n+1}$ in $K_n\cap V_n$. Every ultrafilter converging
to $x$ contains each $K_n$.

Given an open neighbourhood $U$ of $x$, take $n$ with
$V_n\cap\overline{\{x\}}\subseteq U$. If an ultrafilter converges
to $x$ and $y$, these points must be comparable, since otherwise
complete normality gives disjoint open neighbourhoods. If $x\le y$,
then $y\in U$. If $y\le x$ and $y\in K_{n+1}$, the choice of $n$
gives $y\in U$. This also holds for all later $K_j$.
$\blacksquare$
