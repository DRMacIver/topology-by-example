---
value: true
status: lean
lean: TopologyByExample.GapFilter.OneChoice.rothberger
lean_proof: TopologyByExample.GapFilter.OneChoice.rothberger required_pos_ch
---
Arrange a given sequence of $\omega$-covers into infinitely many rows
$(\mathcal U_{i,n})_n$. First fix a row $i$ and a finite set $S$ of
points. Let $P_n$ consist of the finite $t\subseteq\mathbb N$ such that
some $U\in\mathcal U_{i,n}$ contains $S$ and all but countably many
points of $[t]$. Each $A\in\mathcal F$ contains such a $t$. Indeed,
take $U$ covering $S\cup\{A\}$ and a basic neighbourhood of $A$
inside $U$.

By [single selection for the filter](../../theorems/gap-filter-under-ch.md)
choose $t_n\in P_n$ so that each $A\in\mathcal F$ contains some $t_n$.
Fix corresponding choices $U_{i,n}(S)$. The union
$D_i(S)=\bigcup_n([t_n]\setminus U_{i,n}(S))$ is countable.

Make these preliminary choices for every $i,S$. Take a countable set
$E$ containing $D_i(S)$ whenever $S$ is a finite subset of $E$.
To obtain it, start with the empty set, at each step adjoin all
$D_i(S)$ for finite subsets of the current set and all rows, and
take the union after countably many steps. Each finite subset of
this union already occurs at a finite step.

Assign each finite subset of $E$ to a row, repeating as necessary
to fill the rows. Use the choices for that subset in the assigned row.
Given a finite set $H$ of points, consider the row assigned to
$S=H\cap E$. The intersection of the filter members in $H$ is a filter
member, so it contains some $t_n$ of this row. Every point of $H$ thus
lies in $[t_n]$. Those outside $E$ avoid the exceptions and those in $S$
belong to $U_{i,n}(S)$ by construction. This one set contains $H$.
$\blacksquare$
