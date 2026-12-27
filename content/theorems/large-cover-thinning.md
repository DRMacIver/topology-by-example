---
name: 'Thinning a sequence of large covers'
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.thin_large
references:
  - source: tsaban-2011-selection-survey
    locator: §§2 and 7.1, large covers
---
## Statement

A [cover](gamma-and-omega-covers.md) is *large* if every point lies
in infinitely many of its members. Write $\Lambda$ for the class
of large open covers. In a Lindelöf space, each sequence
$(\mathcal U_n)$ of such covers has large subcovers
$\mathcal V_n\subseteq\mathcal U_n$ such that no set belongs to
infinitely many $\mathcal V_n$.

## Proof

In each cover, for each $k\geq1$, the intersections of $k$
distinct members form an open covering. Take countably many of
these intersections covering the space and retain their factors.
Combining the choices for all $k$ gives a countable large subcover.

List the union of these countable subcovers and delete the first $n$
sets on the list from the $n$-th subcover. Deleting finitely many
members preserves largeness and each listed set eventually disappears. $\blacksquare$
