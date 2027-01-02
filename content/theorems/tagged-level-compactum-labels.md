---
name: "Changing the labels of a tagged level compactum"
kind: general
concerns:
  properties: [compact, t2, separable, hereditarily-realcompact, finite-cantor-bendixson-rank, strongly-frechet-urysohn, countable-strong-fan-tightness, alpha-3, alpha-2, partial-transversal-dichotomy, full-transversal-dichotomy]
  spaces: [tagged-level-compactum, tagged-level-space]
status: lean
lean: TopologyByExample.Alpha.TransversalLevels.compact_of_labels
---
## Statement

Let $S\subseteq\mathbb N^{\mathbb N}$ be an
[unbounded](bounding-dominating-splitting-numbers.md) family of strictly
increasing functions. Suppose that for every sequence of infinite
sets $M_n\subseteq\mathbb N$ there is a choice $m(n)\in M_n$ such
that for each $f\in S$ the set $\{n\mid m(n)=f(n)\}$ is finite.

Take any injection $e:S\to T\subseteq 2^{\mathbb N}$. Form the
[compactification of the tagged traces](q-set-tagged-level-normal.md)
using $I=S$ and $f_i=i$. Then this compactification satisfies
[conditions $(\ast_{|S|})$](full-transversal-compact-sharp.md).

## Proof

Write $Y$ for the Ψ-space and $X=Y\cup\{\infty\}$ for its
compactification. Distinct labels have only finitely many common
prefixes, each contributing finitely many points per trace. Thus
the traces are almost disjoint.

*The positive properties.* The space $Y$ is
[Hausdorff](../families/psi-spaces/values/t2.md) with a
[compact open base](../families/psi-spaces/values/compact-open-basis.md).
Therefore $X$ is [compact](one-point-compactification-compact.md)
and [Hausdorff](one-point-compactification-t2.md).
Adjoining $\infty$ to the [dense set of natural points](../families/psi-spaces/values/separable.md)
gives separability of $X$.

Use the [injection into the Cantor square](../spaces/tagged-level-compactum/results/cantor-labels.md)
with the new labels. The first coordinate sends the tip $p_f$ to
$e(f)$ and a triple to its word padded with zeros. Use the zero
sequence on unused integers. Every prescribed prefix of $e(f)$
occurs on all but finitely many points of $C_f$, giving continuity
at the tip. The second coordinate sends each natural number $j$
to the sequence supported at $\{j\}$ and each tip to zero. Its bits
are continuous since the natural singletons are clopen. Together
these coordinates separate points. Thus $Y$ is
[submetrizable](../properties/submetrizable.md). The compactification
has [strong Fréchet selection](one-point-submetrizable-strong-selection.md)
and [$\alpha_3$](one-point-submetrizable-alpha-3.md).
These give the [Fréchet–Urysohn property](strongly-frechet-urysohn-implies-frechet-urysohn.md)
and [$\alpha_4$](alpha-3-implies-alpha-4.md), hence
[countable strong fan tightness](frechet-urysohn-alpha-4-implies-countable-strong-fan-tightness.md).
Also [$\alpha_3$ gives the partial dichotomy](alpha-3-implies-partial-transversal-dichotomy.md).

Each compact open set of $Y$ is clopen, so the indicators of the
basic sets separate points from closed sets. Thus $Y$ is
[completely regular](../properties/completely-regular.md). It has
[at most $\mathfrak c$ points](../families/psi-spaces/values/cardinality-at-most-c.md),
so the [cardinality criterion for submetrizable spaces](submetrizable-completely-regular-cardinality-at-most-2-to-c-implies-hereditarily-realcompact.md)
gives hereditary realcompactness. This
[passes to $X$](one-point-compactification-hereditarily-realcompact.md)
since $Y$ has compact neighbourhoods at every point.

*The derivatives.* As in the [compact cover argument](../spaces/tagged-level-compactum/results/convergence.md),
a compact subset of $Y$ is covered by finitely many tips with their
traces and finitely many natural singletons. Thus neighbourhoods of
$\infty$ contain all but finitely many tips. There are
$|S|\ge\mathfrak b>\aleph_0$ tips by [unboundedness](bounding-dominating-splitting-numbers.md).
Each is nonisolated in $X$ since its trace is infinite. Thus $X'$
consists of $\infty$ and the tips. Each tip is isolated in $X'$.
This gives $|X|=|X'|=|S|$, $X''=\{\infty\}$ and $X'''=\varnothing$.

*The first tag.* The same compact cover argument shows that a set
converges to $\infty$ exactly when it meets each trace finitely.
The [levels](../spaces/tagged-level-space/full-transversal-dichotomy.md)
$L_n=\{(1,s,k)\mid |s|=n\}$ meet each trace once. In any thinning
of $L_n$ the last coordinates still form an infinite set, since
there are only finitely many words of length $n$. Choosing these
coordinates eventually different from every $f\in S$ gives a
converging full transversal.

If a converging set $A$ almost contained infinitely many levels, for
each $n$ take $j(n)>n$ with $L_{j(n)}\setminus A$ finite. Bound the
last coordinates of this finite set by $g(n)$, taking $0$ when the
set is empty. For each $f\in S$ the point of $C_f$ in $L_{j(n)}$
eventually lies outside $A$, giving
$f(n)\le f(j(n))\le g(n)$ eventually. This contradicts unboundedness,
so the full dichotomy fails at $\infty$.

*The second tag.* Each [column](../spaces/tagged-level-space/alpha-2.md)
$\{(2,s,k)\mid k\in\mathbb N\}$ meets every trace finitely. If a
converging set met all columns, choose $(2,s,k_s)$ in it for each
word $s$. For each $f\in S$ the points chosen at its successive
prefixes eventually lie outside $C_f$. Hence
$f(n)<\max_{|s|=n}k_s$ eventually, again contradicting unboundedness.
In particular $\alpha_2$ fails at $\infty$. $\blacksquare$
