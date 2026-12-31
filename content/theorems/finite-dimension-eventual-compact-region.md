---
name: 'Open sets with compact closure from eventual selections in finite dimension'
kind: general
concerns:
  properties: [countable-pi-character, countable-tightness, finite-dimensional, k1-space, pseudoradial, k-menger, compact]
status: lean
lean: TopologyByExample.CoverGames.EventualCompactSelection.compact_region
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md)
with [countable tightness](../properties/countable-tightness.md),
[countable $\pi$-character](../properties/countable-pi-character.md)
and compact point closures. Suppose $X$ is a
[$k_1$-space](../properties/k1-space.md) or
[pseudoradial](../properties/pseudoradial.md).

A *$k$-cover* of $X$ is a family of proper open subsets such that every
compact subset of $X$ lies in a member of the family.
Suppose that from every sequence of $k$-covers one can select finitely
many members at each round so that every compact set is contained in a
selected member at every sufficiently late round. Then every nonempty
open set contains a nonempty open set with compact closure.

## Proof

Suppose some nonempty open $O$ contains no such set. Write
$\dim X\le d$. We will construct $d+2$ disjoint closed sets such that
any open sets containing them have a common point.

*The open sets to test.* The selection hypothesis implies
[$k$-Menger](../properties/k-menger.md), hence
[$k$-Lindelöf](k-menger-implies-k-lindelof.md) and
[Lindelöf](k-lindelof-implies-lindelof.md).
For each nonempty open $U\subseteq O$ the closed set $\overline U$ is
Lindelöf and noncompact. Take a countable open cover of $\overline U$
with no finite subcover, using open sets of $X$. Choose a point
of $\overline U$ missed by each finite initial segment. The set $D_U$
of chosen points cannot be covered by any finite part of this cover,
even after adjoining $X\setminus\overline U$.

For each $y\in D_U$ take a countable subset of $U$ with $y$ in its
closure. At its points take countable local $\pi$-bases, retaining
just the sets contained in $U$. Every open neighbourhood of $y$
contains one of the retained sets, since it meets the countable
subset. Start with $O$ and repeat this construction for the open
sets obtained at each step. We get a countable family $\mathcal B$
of nonempty open sets such that whenever $U\in\mathcal B$ and an open
set $V$ meets $D_U$, some member of $\mathcal B$ lies in $U\cap V$.

*Choosing the closed sets.* List the pairs of a member $U\in\mathcal B$
and a colour from $0,\ldots,d+1$, with each pair repeated infinitely
often. At each occurrence take as a $k$-cover the finite unions of
the open cover of $X$ constructed for $D_U$. Apply the selection
hypothesis and choose a point of $D_U$ missed by all the selected
members at that round. Each compact set contains only finitely many
terms of the resulting sequence.

Thin the sequence, keeping each pair represented, until the point
closures are pairwise disjoint. At each step the union of the finitely
many earlier closures is compact. So is its saturation, the intersection
of all its open supersets. Choose the next point outside this saturation
to keep its closure disjoint from the earlier ones.

For each colour take the union of the closures of the points with
that colour. Each compact set meets just finitely many of the closures,
since its saturation contains the corresponding points. The unions
are [closed by the compact or transfinite sequence test](open-relative-region-pi-character.md).
Any open set containing one colour's union meets $D_U$ for every
$U\in\mathcal B$. Starting at $O$ and refining within $\mathcal B$
once per colour therefore gives a nonempty open set inside all
the chosen open supersets.

This is impossible. Cover $X$ by the $d+2$ open sets obtained by
deleting all but one of the closed sets at a time. In an open shrinking
that still covers $X$, each closed set must remain in its own member.
A shrinking of order at most $d+1$ would have empty common
intersection. $\blacksquare$
