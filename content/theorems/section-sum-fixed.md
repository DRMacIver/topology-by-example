---
name: 'A nonconstant self-map of a marked sum is continuous exactly when it is continuous on the ordinary sum and fixes the marks of an ultrafilter set of rows'
kind: general
concerns: {properties: [hyperconnected, fixed-point-property]}
status: lean
lean: TopologyByExample.SectionSum.self_iff
---
## Statement

Let $p$ be a [free ultrafilter](../glossary/filter-and-ultrafilter.md) on
$\mathbb N$ and let $K$ be a [Hausdorff](../properties/t2.md) space such that
the ordinary sum $\mathbb N\times K$ is
[compactly generated](../properties/k2-space.md). Let $X(p,a)$ be the
[marked sum](section-sum-density.md) with marks $m_n=(n,a_n)$.
A nonconstant function $f:X(p,a)\to X(p,a)$ is continuous if and only if

* it is continuous as a map from the ordinary sum to itself, and
* $\{n:f(m_n)=m_n\}\in p$.

## Proof

Suppose first that $f$ is continuous. Precomposing with the continuous
identity from the old sum and applying [compact tests](section-sum-tests.md)
gives the first condition. By [the comparison argument](section-sum-comparison.md),
the row index $g(n)$ of $f(m_n)$ satisfies $g_*p=p$.

We claim that $g(n)=n$ on a member of $p$. Otherwise one of
$\{n:g(n)<n\}$ and $\{n:g(n)>n\}$ belongs to $p$. In the first case
colour the integers with two colours in increasing order, always
assigning the opposite colour from $g(n)$ when $g(n)<n$.
In the second case, for each $N$ colour $0,\ldots,N$ in descending
order, assigning the opposite colour from $g(n)$ when $n<g(n)\leq N$.
Give the remaining integers either colour. Taking the $p$-limit of these
colourings over $N$ assigns opposite colours whenever $n<g(n)$, since
for each such pair all sufficiently late colourings separate it.
In either case one colour class and its inverse image belong to $p$,
yet their intersection misses the chosen member of $p$.

Now remove from each row $n$ the point $f(m_n)$ if it lies in that
row and differs from $m_n$. What remains is open in the old sum and
contains every mark. By the comparison argument, $f(m_n)$ belongs to
this open set for $p$-many $n$. Intersecting with the set where
$g(n)=n$ gives the second condition.

Conversely, preimages of nonempty open sets are open in the old sum.
Each contains the marks whose indices belong both to the fixed set
and to the set of indices of marks in the given open set. This
intersection belongs to $p$, as required. $\blacksquare$

A constant map fixes its value and a nonconstant continuous map fixes
infinitely many marks. So $X(p,a)$ has the
[fixed-point property](../properties/fixed-point-property.md).
