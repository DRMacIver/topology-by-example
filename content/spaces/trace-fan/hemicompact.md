---
value: false
status: lean
lean: TopologyByExample.TraceFan.not_hemicompact_of_ch
lean_proof: "TopologyByExample.TraceFan.not_hemicompact_of_ch required_pos_ch"
---
Suppose $(K_j)_{j\in\mathbb N}$ is a sequence of compact sets such
that every compact set lies in some $K_j$. The rows are
[compact-finite](results/rows.md), so the set
$$
D=\bigcup_{n\in\mathbb N}\left(R_n\setminus\bigcup_{j\le n}K_j\right)
$$
contains all but finitely many points of each row. Each $K_j$ meets
$D$ only in the first $j$ rows, in a finite set in each. Hence $D$
is compact-finite, contradicting the
[obstruction for the rows](results/rows.md). $\blacksquare$
