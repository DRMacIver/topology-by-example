---
name: Convergence and the number of occupied rows
order: 2
status: lean
lean: TopologyByExample.TorontoRows.converges_iff
---
## Statement

For a subset $A$ of the [space](../index.md) and a point $x$,
every neighbourhood of $x$ contains all but finitely many points
of $A$ if and only if $A$ meets only finitely many rows.

## Proof

If $A$ meets only finitely many rows, any row-finite set meets $A$
in a finite set. This applies to the complement of any open
neighbourhood of $x$.

If $A$ meets infinitely many rows, pick one point of $A$ in each
of these rows and discard $x$ if chosen. The resulting infinite
set is row-finite, so its complement is an open neighbourhood
of $x$ missing infinitely many points of $A$. $\blacksquare$
