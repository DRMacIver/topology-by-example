---
name: 'Property D and finite selections'
order: 11
status: lean
lean: TopologyByExample.ColumnSequences.Data.propertyD_iff
---
## Statement

Say that a space has *property D* if every countable closed discrete
set and every disjoint closed set have disjoint open neighbourhoods.
Here property D holds if and only if avoidance holds for every finite
selection.

## Proof

*Sufficiency.* Suppose $E$ is countable, closed and discrete and
$W$ is open with $E\subseteq W$. We construct a clopen set between
$E$ and $W$.

Each $E\cap K_n$ is finite by [compactness](columns.md). Using
avoidance gives clopen bands whose union contains $E\cap Q$ and
misses $Y$. In each column also take a band inside $W$ containing
$E\cap K_n$, over a clopen set, by the finite subcover argument in
the [compact selection criterion](compact-selection.md). Intersect
these two bands by intersecting their clopen sets and taking the
larger cutoff. Avoidance is preserved, so the new union is clopen
and contained in $W$.

Give the tips of $E$ distinct natural numbers. At each take a tail
inside $W$ starting at least at that number. Their union is clopen.
Each column has only finitely many terms of the union, so a high
enough cutoff excludes them. Other tips have their own disjoint
tails. Finally add the set of terms of $E$, itself clopen since all
terms are isolated and every subset of $E$ is closed. This completes
the construction. For a disjoint closed set $F$ take $W$ to be its
complement.

*Necessity.* The [union of a finite selection](finite-parts.md) is
countable, closed and discrete. Separate it from the
[closed set of tips](tips.md) and use the
[compact selection criterion](compact-selection.md). $\blacksquare$
