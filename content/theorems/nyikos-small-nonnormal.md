---
name: A separable first countable nonnormal space of size at most $\aleph_1$
kind: general
status: lean
lean: TopologyByExample.Nyikos.exists_small_nonnormal
concerns:
  properties: [normal, separable, first-countable, zero-dimensional, t2]
references:
  - {source: bardyla-nyikos-zdomskyy-2025, locator: "Lemma 6.1", note: "The existence statement. The proof below uses a Luzin almost disjoint family."}
---
## Statement

There is a [zero-dimensional](../properties/zero-dimensional.md)
Hausdorff space of cardinality at most $\aleph_1$ which is
[first countable](../properties/first-countable.md) and
[separable](../properties/separable.md) but
[not normal](../properties/normal.md).

## Proof

*An almost disjoint family.* We construct infinite subsets
$L_\alpha$ of $\mathbb N$ for $\alpha<\omega_1$ whose pairwise
intersections are finite. They will also satisfy, for each $\alpha$
and $k\in\mathbb N$,
$$
L_\alpha\cap L_\beta\cap\{m:m\ge k\}\ne\emptyset
\quad\text{for all but finitely many }\beta<\alpha.
$$

Fix a partition of $\mathbb N$ into countably infinitely many
infinite sets. Require each $L_\alpha$ to have finite intersection
with each part. At stage $\alpha$ list the parts and all earlier
$L_\beta$ without repetition as $A_0,A_1,\ldots$. This is possible
because $\alpha$ is a [countable ordinal](../glossary/ordinal-and-cofinality.md).
Choose $m_n\ge n$ from $A_n\setminus\bigcup_{i<n}A_i$.
Only finitely many points of $A_n$ are excluded by the earlier sets.
The choices are distinct and $L_\alpha=\{m_n:n\in\mathbb N\}$
meets $A_i$ only among $m_0,\ldots,m_i$. The displayed condition
holds because each $A_n$ with $n\ge k$ contains $m_n\ge k$.

*Two inseparable families.* Partition $\omega_1$ into uncountable
sets $H,K$. There is no $C\subseteq\mathbb N$ containing all but
finitely many points of each $L_\alpha$ for $\alpha\in H$ and meeting
each $L_\beta$ for $\beta\in K$ in only finitely many points. Indeed,
if there were, some $k$ would satisfy
$L_\alpha\cap\{m:m\ge k\}\subseteq C$ for infinitely many
$\alpha\in H$, since $H$ is uncountable. Select countably infinitely
many such indices and take $\beta\in K$ greater than all of them.
This is possible since the supremum of countably many countable
ordinals is countable. Increase $k$ so that $L_\beta$ misses $C$
above this bound. The displayed condition for $\beta$ gives a
contradiction.

*The space.* Make $\mathbb N$ open and discrete and add points
$p_\alpha$ with neighbourhood bases
$$
\{p_\alpha\}\cup\{m\in L_\alpha:m\ge k\},\qquad k\in\mathbb N.
$$
These are decreasing bases and all other points of each basic set
are isolated. Distinct added points have disjoint basic neighbourhoods
by finiteness of intersections. A fixed natural number can be omitted
at any added point. Hence the space is Hausdorff and the displayed
sets are clopen, as are the isolated singletons. The countable bases
give first countability, and $\mathbb N$ is dense because each
$L_\alpha$ is infinite. The size is at most $\aleph_1$.

Every subset of the added points is closed. Disjoint open
neighbourhoods of $\{p_\alpha:\alpha\in H\}$ and
$\{p_\beta:\beta\in K\}$ would give a forbidden $C$ by taking
the natural numbers in the first neighbourhood. $\blacksquare$
