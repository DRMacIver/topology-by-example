---
name: Rational interval levels over βℕ
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RationalUltrafilterLevels.Space
  module: TopologyByExample.Spaces.RationalUltrafilterLevels
forms:
  subject: the space of rational interval levels over βℕ
---
## Definition

Take isolated points $d_n$ for $n\in\mathbb N$ and, for each pair
of rationals $a<b$, a level of points $(p,(a,b))$ indexed by the
[ultrafilters](../stone-cech-naturals/index.md) $p\in\beta\mathbb N$.
Write $\pi(d_n)=\hat n$ for the principal ultrafilter at $n$ and
$\pi(p,(a,b))=p$.

For $A\subseteq\mathbb N$ and $t\in\mathbb Q$ put
$$
T(A,t)=\{d_n:n\in A\}\cup
\{(q,(c,d)): A\in q,\ t<c\}.
$$
At $x=(p,(a,b))$ take the basic neighbourhoods
$\{x\}\cup T(A,t)$ with $A\in p$ and $t<b$.
A common refinement uses the intersection of the two sets of
naturals and the larger threshold. The tail $T(A,t)$ itself is open,
since each point $(q,(c,d))$ in it satisfies $t<c<d$.

The projection $\pi$ is a continuous surjection. Each level maps
onto $\beta\mathbb N$, and the preimage of a basic clopen set
$\widehat A=\{q:A\in q\}$ contains a basic neighbourhood of each of
its points, using $A$ itself.

## Description

The interval endpoints play different roles. A threshold equal to
the lower endpoint isolates each point within its level, giving
[σ-discreteness](sigma-discrete.md). Raising the threshold towards
the upper endpoint leaves room for an intermediate level, which gives
[core compactness](core-compact.md).

The [countable dense set](separable.md) of
[isolated points](dense-isolated-points.md) determines the
[closures of open sets](results/open-closures.md). In particular the
space is [extremally disconnected](extremally-disconnected.md) and
[quasi-H-closed](quasi-h-closed.md). It has a
[proper dense cozero set](results/nonclosed-cozero.md) and a
[continuous real function with uncountable range](functionally-countable.md).

It is [$T_D$](t-d.md), yet [no point is closed](has-closed-point.md).
