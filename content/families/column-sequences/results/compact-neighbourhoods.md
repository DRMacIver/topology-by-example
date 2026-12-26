---
name: 'Compact neighbourhoods and finite levels'
order: 17
status: lean
lean: TopologyByExample.ColumnSequences.Data.weaklyLocallyCompact_iff
---
## Statement

Every point has a compact neighbourhood if and only if in each
column all sufficiently high levels are finite.

## Proof

*Sufficiency.* In column $n$, let every level above $k$ be finite.
An open cover of $B_n(K_n,k)$ has a finite subfamily covering $K_n$.
Its union contains $B_n(K_n,\ell)$ for some $\ell\ge k$ by the
[compact selection argument](compact-selection.md). Only the
finitely many finite levels at heights $k+1,\ldots,\ell$ can remain
uncovered, so the original band is compact. The
[compact open sets](sequences.md) $T_i(0)$ cover all other points.

*Necessity.* Each [compact column](columns.md) is contained in
the interior of a compact set, by covering the column with finitely
many interiors of compact neighbourhoods. That interior contains
$B_n(K_n,k)$ for some $k$, again by compactness. Every level above
$k$ is a [closed discrete set](discrete-cover.md) contained in that
compact set, hence finite. $\blacksquare$
