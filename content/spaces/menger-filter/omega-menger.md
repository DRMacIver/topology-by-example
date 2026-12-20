---
value: true
status: lean
lean: TopologyByExample.GapFilter.FiniteChoice.menger
---
Partition the sequence of $\omega$-covers into infinitely many rows
$(\mathcal U_{i,n})_n$. For the moment fix a row $i$ and a finite
set $S$ of points. Let $P_n$ consist of all finite $t\subseteq\mathbb N$
for which some $U\in\mathcal U_{i,n}$ contains $S$ and all but
countably many points of $[t]$. Each $A\in\mathcal F$ contains a
member of $P_n$. Indeed, take $U$ containing $S\cup\{A\}$ and use
a basic neighbourhood of $A$ inside $U$.

By the [finite selection property of the filter](../../theorems/gap-filter-finite-selections.md)
we can select finitely many $t$ from each $P_n$ so that every
$A\in\mathcal F$ contains a selected $t$. For each selected $t$
fix a corresponding $U$ and let $D_i(S)$ be the union of the
countable sets $[t]\setminus U$ over these choices.

Do this for each row and each finite $S$. Starting with the empty
set, at each step adjoin all $D_i(S)$ for finite subsets $S$ of the
current set and all $i$. The union $E$ after countably many steps
is countable. Every finite subset $S$ of $E$ appears at a finite
step, so all $D_i(S)$ lie in $E$.

Assign the rows to the finite subsets of $E$, using each subset at
least once, and keep the choices for the assigned subset in each row.
For any finite set $H$ of points use a row assigned to $S=H\cap E$.
The intersection of the filter members in $H$ contains some $t$
selected in this row. Hence $H\subseteq[t]$. The corresponding $U$
contains $S$ and all points of $[t]$ outside $E$, so $H\subseteq U$.
Thus the choices form an $\omega$-cover. $\blacksquare$
