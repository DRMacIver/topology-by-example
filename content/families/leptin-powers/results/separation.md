---
name: 'Complete normality'
order: 15
status: lean
lean: TopologyByExample.Leptin.complete_iff
---
## Statement

The space $Y$ is completely normal exactly when $J$ is finite and
$|I|=\aleph_1$.

## Proof

*Finitely many rows and $\aleph_1$ columns suffice.* Order the columns
in type $\omega_1$. Use neighbourhoods requiring agreement on all
rows through an inclusive initial segment of columns. These form
local bases since each countable set of columns is bounded. Any two
intersecting neighbourhoods of this form are nested. To separate two
separated sets, take about each point such a neighbourhood missing
the opposite set. Neighbourhoods from opposite sides cannot meet,
since the larger would contain the centre of the smaller.

*Complete normality forces both restrictions.* For two disjoint
sets of cells consider the two corresponding families of arrays with
one occupied cell. The families are separated, since each array can
test its own occupied cell. Suppose disjoint open enlargements exist.
Choose a basic neighbourhood within its enlargement at each array.
For any pair from opposite families, at least one of the two cells
must lie among the tests at the other. Otherwise the array occupying
both cells lies in both enlargements.

If $|I|>\aleph_1$, use one row. Take $\aleph_1$ columns on one side
and the remaining columns on the other. All tests on the first side
together use at most $\aleph_1$ columns, so miss some second-side
cell. Its countable test misses a first-side cell, a contradiction.

If $J$ is infinite, use all columns of a fixed row on one side
and a single column in countably infinitely many other rows on the
other side. The latter tests together use only countably many columns.
Choose a first-side cell outside them. Its test uses only finitely
many rows, again a contradiction. $\blacksquare$
