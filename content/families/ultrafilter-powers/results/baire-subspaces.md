---
name: 'A criterion for closed subspaces to be Baire'
order: 14
status: lean
lean: TopologyByExample.Canjar.baire_of_thick
---
## Statement

Let $Z$ be closed in $p^J$. Suppose some $A\in p$ is a
pseudointersection of all rows of all points in a dense subset $D$
of $Z$. Then $Z$ is a Baire space.

## Proof

Number the rows by distinct natural numbers. At step $n$ the rows
numbered at most $n$ are *active*. The rectangle at depth $n$ uses
these rows and the columns numbered at most $n$. Prescribing the
entries on these rectangles gives a neighbourhood base at each
point.

Let $U_n$ be relatively open dense subsets of $Z$. Start in any
nonempty relatively open set with a cylinder centred at a point of
$D$, always taking cylinders relative to $Z$. At step $n$, given
finitely many forbidden columns, ask for agreement with the current
centre throughout the rectangle at depth $n$ and in the forbidden
columns on all active rows. These finitely many extra tests still
leave a nonempty open set in the cylinder. Choose a new centre there
in $D\cap U_n$, and a smaller cylinder about it contained in this
open set and $U_n$.

Take as exceptions the columns of $A$ where the centres differ in
an active row. There are finitely many, since each of the finitely
many rows involved contains almost all of $A$. By the
[two-run argument](two-runs.md) one can avoid a common $L\in p$
at all steps.

Each bit stabilises, giving an array in the ambient cube. Once a
row becomes active, its entries on $A\cap L$ stay unchanged.
Its limiting set of ones thus contains the intersection of $A\cap L$
with a member of $p$, so the limit belongs to $p^J$. It lies in $Z$
by closedness and in every chosen cylinder since these are relatively
closed and nested. Thus $\bigcap_n U_n$ meets the initial open set. $\blacksquare$
