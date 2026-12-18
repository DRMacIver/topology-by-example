---
value: true
status: lean
lean: TopologyByExample.ThickFan.totallySeparated
lean_proof: TopologyByExample.ThickFan.totallySeparated Filter.hyperfilter_le_cofinite
---
Each row $R_n$ is clopen. Its complement contains every other row,
and the cofinite set $\mathbb N\setminus\{n\}$ belongs to $\mathcal U$.
Thus rows distinguish points on different rows and separate every
row from $p$. Within a row, any two distinct points are separated by
an isolated singleton $\{d_{n,m}\}$, which is clopen since deleting
one isolated point leaves a tail on its row and all other rows intact.
$\blacksquare$
