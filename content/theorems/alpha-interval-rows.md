---
name: A test for failure of the full transversal dichotomy on coded branches
kind: general
concerns:
  properties: [full-transversal-dichotomy]
  operators: [one-point-compactification]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Branch.not_fullAt_rangeCode
---
## Statement

Let $(x_i)_{i\in I}$ be strictly increasing functions
$\mathbb N\to\mathbb N$ such that the family $\{x_i\mid i\in I\}$
is [unbounded for eventual domination](bounding-dominating-splitting-numbers.md).
Suppose that for every sequence of infinite $M_n\subseteq\mathbb N$
there is an $m$ with $m(n)\in M_n$ for every $n$ such that
for each $i$, $m(n)\ne x_i(n)$ for all sufficiently large $n$.

Identify each $x_i[\mathbb N]$ with its characteristic function in
[Cantor space](../spaces/cantor-set/index.md). Let $Y$ be the
set of these labels. The [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
fails at infinity in the [one-point compactification](../operators/one-point-compactification.md)
$K(Y)$ of the [Ψ-space](../families/psi-spaces/index.md) of their branches.

## Proof

The branch of a binary sequence consists of its finite initial
segments. We use the finite binary words as isolated points.
A set in $K(Y)$ [converges to infinity](compact-psi-convergence.md)
exactly when it meets each labelled branch finitely.

*The rows.* Number bit positions from zero. Let $R_n$ consist
of all finite binary words ending in their $(n+1)$-st one.
These rows are pairwise disjoint and countably infinite, since
arbitrarily many zeros can precede the ones. The branch for
$x_i$ meets $R_n$ in exactly one word $w(i,n)$, whose last
position is $x_i(n)$. Hence each row converges to infinity.

*Every thinning has a convergent full transversal.* Fix infinite
$T_n\subseteq R_n$. The set $M_n$ of final positions of words
in $T_n$ is infinite, since only finitely many binary words have
a given length. Apply the choice hypothesis and take a word in
each $T_n$ ending at position $m(n)$. For fixed $i$ this word
can lie on the corresponding branch only if $m(n)=x_i(n)$.
This happens only finitely often, so the chosen set converges
to infinity.

*Cofinite capture would bound the enumerations.* Suppose $B$
converges to infinity and $R_n\setminus B$ is finite for all
$n$ in an infinite set $D$. For $n\in D$ let $b(n)$ bound the
final positions of these omitted words, taking $0$ if there are
none. Fix $i$. The words $w(i,n)$ are distinct and on a single
labelled branch, so all sufficiently late ones are outside $B$.
It follows that $x_i(n)\le b(n)$ for all sufficiently large
$n\in D$.

For each $k$ let $n(k)$ be the least member of $D$ at least $k$.
For every $i$, eventually
$$
 x_i(k)\le x_i(n(k))\le b(n(k)).
$$
The function $k\mapsto b(n(k))$ would bound the entire family,
contrary to hypothesis. Thus neither alternative of the
dichotomy holds for these rows. $\blacksquare$
