---
value: false
status: lean
lean: TopologyByExample.InitialSegmentRows.not_kMenger
---
For each $i$ use the family $\mathcal U_i$ of all open sets
$$U(i,m)=(X\setminus R_i)\cup\{(i,j):j<m\}\quad(m\in\mathbb N).$$
This is a $k$-cover. No member is the whole space, and compactness
gives a finite subcover of each compact subset, hence a single member
containing it since the family is increasing.

Given finite selections from the $\mathcal U_i$, choose $x_i\in R_i$
outside every selected member of $\mathcal U_i$. The sequence $(x_i)$
converges to $x_0$, since every neighbourhood contains all sufficiently
late rows. Its range is therefore compact. No selected set contains
this range. $\blacksquare$
