---
name: 'Classification of the three row ideals when $\mathfrak b=\mathfrak c$'
kind: general
concerns:
  properties: [countable, t2, almost-discrete, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.display_iff
---
## Statement

Suppose the [bounding number](bounding-dominating-splitting-numbers.md)
$\mathfrak b$ equals the continuum $\mathfrak c$. Let $B,H,T$ be
families of subsets of $\mathbb N$.

The unique nonisolated point of some countable Hausdorff
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space
[displays $(B,H,T)$](alpha-triple-tests.md) if and only if
both of the following hold.

1. $B\subseteq H\subseteq T$ are ideals containing all finite sets.
   The full power set is allowed.
2. $B$ is [closed below $\mathfrak b$](alpha-row-closure.md).
   That is, $\mathcal G^{\perp\perp}\subseteq B$ whenever
   $\mathcal G\subseteq B$ and $|\mathcal G|<\mathfrak b$.

## Proof

*Constructing the display.* Index the members of $B$ by distinct
[ordinals](../glossary/ordinal-and-cofinality.md) below $\mathfrak b$,
and separately enumerate $\mathbb N^{\mathbb N}$ as
$(f_\xi)_{\xi<\mathfrak b}$ without repetitions. Both are possible
by $\mathfrak b=\mathfrak c$. For $f_\xi$ take $\mathcal G_{f_\xi}$
to consist of the members of $B$ indexed strictly before $\xi$.
It has size less than $\mathfrak b$, so its double orthogonal
lies in $B$.

For $E\in B$ indexed by $\eta$, take $g$ eventually dominating all
$f_\xi$ with $\xi\le\eta$. There are fewer than $\mathfrak b$ such
functions. Thus for every $\xi$,
$$
 \{n\in E\mid g(n)<f_\xi(n)\}\in\mathcal G_{f_\xi}^{\perp\perp}.
$$
For $\xi\le\eta$ the set is finite. For $\xi>\eta$ it is a subset
of $E\in\mathcal G_{f_\xi}$. The
[partial graph construction](alpha-triple-graphs.md) now gives the
display.

*Necessary conditions.* The [three row requirements](alpha-triple-tests.md)
are successively weaker. Finite unions of converging witnesses
converge, and finite unions of rows witness all finite sets of
labels. This gives the nested ideals. The
[closure theorem](alpha-row-closure.md) gives the second condition.
$\blacksquare$

## Prescribing only the first ideal

Under the same hypothesis, a family $B$ occurs as the cofinite
ideal of some array exactly when it is closed below
$\mathfrak b$. Necessity holds even for overlapping rows. For
sufficiency, closure already implies the ideal laws. The double
orthogonal of the empty family contains the finite sets, and the
double orthogonal of any two members contains their union and
all its subsets. Apply the classification with both later ideals
full. By the [restriction criterion](alpha-row-restrictions.md)
this also characterises the families $\mathcal B(F)$. $\blacksquare$
