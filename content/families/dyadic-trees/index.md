---
name: Dyadic trees of integer lines
parameters: 'a proper filter $\mathcal F$ on $\mathbb N$ containing the cofinite sets'
conditions:
  - {id: cofinite, statement: '$\mathcal F$ is the cofinite filter', lean: 'F = Filter.cofinite'}
  - {id: ultra, statement: '$\mathcal F$ is an ultrafilter', lean: '∃ G : Ultrafilter ℕ, F = G.toFilter'}
lean:
  binders: '(F : Filter ℕ) [Filter.NeBot F] [Fact (F ≤ Filter.cofinite)]'
  space: TopologyByExample.DyadicTree.Tree F
  module: TopologyByExample.Spaces.DyadicTree
forms:
  subject: a dyadic tree of integer lines
---
## Definition

Take one copy of $\mathbb Z$ for each finite word $s$ of natural numbers
and a single additional point $p$, the *tip*. Write $\varepsilon$ for the
empty word and $i::s$ for the word obtained by prefixing $i$ to $s$.
The *children* of $(s,n)$ with label $i$ are
$$
(i::s,2n-1),\quad (i::s,2n),\quad (i::s,2n+1).
$$
In particular, adjacent integers share a child for every label.

For $N\in\mathbb N$, define cutoffs on the lines by
$$
c_N(\varepsilon)=-N,\qquad c_N(i::s)=2c_N(s)+1.
$$
Put $T_N=\{p\}\cup\{(s,n):n\le c_N(s)\}$. Fix a proper filter
$\mathcal F$ on $\mathbb N$ containing all cofinite sets. A set $U$ is
open if it satisfies both of the following conditions.

* If $p\in U$, then $T_N\subseteq U$ for some $N$.
* For each $(s,n)\in U$, the labels $i$ for which all three children
  of $(s,n)$ with label $i$ belong to $U$ form a member of $\mathcal F$.

These conditions are preserved by arbitrary unions and finite
intersections, since the sets $T_N$ decrease with $N$ and $\mathcal F$
is a filter. Each $T_N$ is open by the recursion for the cutoffs.

## Description

Every line is discrete as a subspace, yet its adjacent integers
[have no disjoint neighbourhoods](values/t2.md) in the whole space.
The tip joins the negative ends of all the lines and is a
[dispersion point](values/has-dispersion-point.md).
The positive integers on the line of the empty word have
[no accumulation point](values/limit-point-compact.md).
The space is nevertheless [paracompact](values/paracompact.md).

With the cofinite filter the shared children give a
[sequence with two limits](values/unique-sequential-limits.md).
With a free ultrafilter every compact set missing the tip is finite,
and [the square is KC](values/kc-square.md).
