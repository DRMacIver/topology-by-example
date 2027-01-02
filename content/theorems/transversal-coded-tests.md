---
name: 'Avoiding the members which disagree with a splitting code'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
references:
  - source: guzman-2018-mad-families
    locator: '§5.2, pp. 74–76, proof of Theorem 168, especially Claim 169'
    note: 'Uses distinct binary sequences, shorter prefixes and first disagreements in a construction of a +-Ramsey family. These ideas are adapted here to thinning rows.'
status: lean
lean: TopologyByExample.Alpha.Transversal.Coded.avoid
---
## Statement

Let $\mathcal M$ be an almost-disjoint family of infinite subsets
of $\mathbb N$. Fix a well-ordered family $(S_\xi)_{\xi<\kappa}$
of subsets of $\mathbb N$. Give each member of $\mathcal M$ split by
some $S_\xi$ its [splitting code](transversal-coded-mad.md), leaving
the others without codes. Assume no two distinct members admit
a common code. Let $\tau$ be a binary sequence of length $a<\kappa$
with $|a|<\mathfrak d$, the [dominating number](bounding-dominating-splitting-numbers.md).
Write $D_\xi$ for the side of $S_\xi$ indicated by $\tau(\xi)$.
A member $A$ *matches* $\tau$ if $A\setminus D_\xi$ is finite
for each $\xi<a$.

Take infinite $Z_m\subseteq B_m$ for distinct $B_m\in\mathcal M$.
Suppose for each $\xi<a$ that $Z_m\setminus D_\xi$ is finite for
all but finitely many $m$. Then there are infinite $T_m\subseteq Z_m$
such that every finite union of members of $\mathcal M$ none of
which matches $\tau$ misses infinitely many $T_m$.

## Proof

Use the following family of sets as tests.

* Take each $A\in\mathcal M$ whose code is a proper initial
  segment of $\tau$.
* Take $\mathbb N\setminus D_\xi$ for each $\xi<a$.
* Take all finite initial segments of $\mathbb N$.

The first list has at most one member of each length $\xi<a$.
Thus there are fewer than $\mathfrak d$ tests. Each meets $Z_m$
only finitely for all but finitely many $m$. For the first list
this uses almost disjointness and the fact that $A=B_m$ for at
most one $m$. For the second list this is the hypothesis.

If $A$ fails to match $\tau$, take the least $\xi<a$ for which
$A\setminus D_\xi$ is infinite. If $A\cap D_\xi$ is infinite too,
then $\xi$ first splits $A$ and $A$ is in the first list. Otherwise
$A$ is covered by the opposite side and a finite initial segment.
Thus any finite union in the statement is covered by a finite
union of tests. Apply the [thinning lemma](transversal-dominating-thin.md)
to the tests. $\blacksquare$
