---
name: 'A joint consistency certificate for the five assertions from the string iteration'
kind: general
status: lean
lean: TopologyByExample.Forcing.Nonmeagre.consistent
---
## Statement

There is a closed first-order sentence of set theory equivalent
in the ambient universe of sets to the conjunction of the
[five assertions from the string iteration](alpha-hitting-strings.md).

* Every nonmeagre family of subsets of $\mathbb N$ has an
  $\omega$-splitting subfamily of size at most $\aleph_1$.
* Some $\omega$-hitting family of infinite subsets of $\mathbb N$
  has no hitting subfamily of size at most $\aleph_1$.
* $\mathfrak c=\aleph_2$.
* $\aleph_1<\mathfrak b$.
* $\aleph_1<\operatorname{cov}(\mathcal M)$.

A countable transitive model of ZFC satisfies this sentence.

## Proof

We describe all five clauses in the language of membership and
use the same model for them all.

*Category and splitting.* Use subsets of $\omega$ for points of
Cantor space by taking characteristic functions. A family is
[nonmeagre](../glossary/meagre-and-nowhere-dense.md) exactly when
it meets every countable intersection of dense open sets.
Indeed the complements of these intersections are meagre, and
taking closures of a nowhere dense cover of a meagre family
gives such an intersection disjoint from it.

Code a sequence of dense open sets by a subset of
$\omega\times\mathcal P(\omega)$. In each section require that
every finite prefix has an extension in the section, and that
each member has a prefix all of whose extensions belong to the
section. Agreement on a prefix of length $m$ just means agreement
on membership below $m$. Since prefix cylinders form a basis
these are exactly density and openness.

For every family meeting all such intersections require a
subfamily injecting into $\omega_1$ which is
[$\omega$-splitting](alpha-hitting-splitting.md). Code a sequence
of infinite sets by a subset of $\omega\times\omega$ with all
sections unbounded. For each such table require a single subfamily
member $B$ such that in every section both membership in $B$
and nonmembership in $B$ occur beyond every bound.

*Hitting.* For [$\omega$-hitting](alpha-hitting-comparison.md)
use the same tables and require infinitely many hits in each
section by a single member. For ordinary hitting quantify over
individual unbounded subsets of $\omega$. The second clause says
there exists an $\omega$-hitting family consisting of infinite
sets such that every subfamily injecting into $\omega_1$ fails
ordinary hitting.

*Cardinals.* Use a bijection of $\mathcal P(\omega)$ with
$\omega_2$ and require that every family of functions from
$\omega$ to $\omega$ injecting into $\omega_1$ has an eventual
upper bound. These express the [continuum](../axioms/continuum-aleph-two.md)
and [bounding number](bounding-dominating-splitting-numbers.md)
clauses.

For the [covering number for category](../axioms/meagre-covering-aleph-one.md)
exclude a cover of Cantor space by at most $\aleph_1$ closed
nowhere dense sets. Such a set is coded by a tree of finite binary
strings, closed under prefixes, in which every string has an
extension outside the tree. Its points are the infinite sequences
with all prefixes in the tree. Conversely the tree of prefixes
of a closed nowhere dense set recovers that set. A cover by at
most $\aleph_1$ meagre sets gives one by at most $\aleph_1$
such trees by taking countably many closed nowhere dense sets
for each member.

The covering bound agrees with the one for Baire space. Cantor
space has a [dense $G_\delta$ copy of Baire space](crowded-polish-baire-embedding.md).
Restricting nowhere dense sets to this dense subspace preserves
nowhere density, and conversely the closure in Cantor space of
a nowhere dense subset of the subspace is nowhere dense there.
The omitted complement is meagre, so covers of size at most
$\aleph_1$ transfer both ways.

These descriptions use only sets, membership and the definable
ordinals $\omega,\omega_1,\omega_2$, giving one closed sentence.
The [model built by the string iteration](alpha-hitting-model.md)
satisfies every clause with all quantifiers interpreted in that
model. $\blacksquare$

The [implications for spaces](alpha-hitting-implications.md) and
the [comparison with the Cohen hypothesis](alpha-hitting-models.md)
use the five assertions as hypotheses.
