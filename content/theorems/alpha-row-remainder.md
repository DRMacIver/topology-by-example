---
name: 'Universal display forces $\mathfrak p=\mathfrak b$ and $\operatorname{cf}(\mathfrak c)\le\mathfrak d$'
kind: general
concerns:
  spaces: [stone-cech-remainder]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.necessary
---
## Statement

Suppose every nested triple of ideals on $\mathbb N$ containing
the finite sets, possibly full, is [displayed](alpha-triple-tests.md)
by some point in some space. Then
$$
 \mathfrak p=\mathfrak b,\qquad
 \operatorname{cf}(\mathfrak c)\le\mathfrak d.
$$
Here $\mathfrak p$ is the [pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md),
$\mathfrak b,\mathfrak d$ are the [bounding and dominating numbers](bounding-dominating-splitting-numbers.md)
and $\operatorname{cf}(\mathfrak c)$ is the
[cofinality](../glossary/ordinal-and-cofinality.md) of the continuum.

## Proof

The [reduction to the first ideal](alpha-triple-universal.md) gives
$\mathfrak p=\mathfrak b$. For the inequality we bound the
$\pi$-character of the [Stone–Čech remainder](../spaces/stone-cech-remainder/index.md)
$\mathbb N^*$ on both sides. A *local $\pi$-base* at $p$ is a
family of nonempty open sets such that each neighbourhood of $p$
contains a member. The *$\pi$-character* of the space is the least
infinite cardinal bounding the sizes needed at all points.

*An upper bound from row ideals.* Let $p$ be any free
[ultrafilter](../glossary/filter-and-ultrafilter.md) on $\mathbb N$.
The ideal $D_p$ of sets outside $p$ occurs as a cofinite row ideal.
Apply the [dominating number bound](alpha-row-nonstar.md) on
$I=\mathbb N$. We get a family $\mathcal Z$ of at most $\mathfrak d$
infinite sets such that for each $A\in p$ some $Z\in\mathcal Z$
meets $\mathbb N\setminus A\in D_p$ finitely. By
[clopen inclusion](../spaces/stone-cech-remainder/results/clopen-inclusion.md),
$\varnothing\ne Z^*\subseteq A^*$. Thus the $Z^*$ form a local
$\pi$-base at $p$.

*The lower bound.* Index the binary sequences without repetition
as $(x_\xi)_{\xi<\mathfrak c}$ and let $x\restriction n$ denote
the first $n$ bits of $x$. Identify $\mathbb N$ with the
countably infinite set of pairs $(n,h)$ where $h$ maps the binary
strings of length $n$ to themselves. Put
$$
 A_{\xi,\eta}=\{(n,h)\mid
 h(x_\xi\restriction n)=x_\eta\restriction n\}.
$$
For fixed $\xi$ the clopen sets $A_{\xi,\eta}^*$ are pairwise
disjoint, since different target sequences have distinct prefixes
at every sufficiently large length. A choice of one set per row
has the finite intersection property. Indeed, the finitely many
source prefixes involved are distinct for all sufficiently large
$n$, so a single $h$ can have all the prescribed values at each
such length. The corresponding intersection of subsets of
$\mathbb N$ is infinite and its clopen set is nonempty.

List the nonempty basic clopen sets as $(V_\xi)_{\xi<\mathfrak c}$,
allowing repetitions. For each $\xi$ choose a clopen set from
row $\xi$ containing none of the $V_\gamma$ with $\gamma<\xi$
as a subset. Each such $V_\gamma$ rules out at most one choice,
and there are fewer than $\mathfrak c$ earlier indices.
By [compactness](../spaces/stone-cech-remainder/compact.md) some
point belongs to all the chosen clopen sets.

Refine each member of a local $\pi$-base at this point to some
$V_\gamma$ inside it. For every $\xi$ one of these $V_\gamma$
lies inside the chosen set from row $\xi$, so $\gamma\ge\xi$.
The indices are cofinal in $\mathfrak c$. This gives the lower
bound $\operatorname{cf}(\mathfrak c)$, and the upper bound was
$\mathfrak d$. $\blacksquare$

If $\mathfrak p<\mathfrak c$ and the continuum is regular,
[optimal realisation of all triples](alpha-triple-obstruction.md)
would therefore require $\mathfrak p=\mathfrak b<\mathfrak d=\mathfrak c$.
