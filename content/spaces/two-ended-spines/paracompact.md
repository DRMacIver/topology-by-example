---
value: true
status: lean
lean: TopologyByExample.TwoEndedSpines.paracompact
---
From an open cover choose a member $U$ containing $P$. For each
$x$ take $N_x$ with $L_{x,n}\subseteq U$ whenever $n\ge N_x$.
Put
$$
B_x=\{e_x\}\ \cup\ \bigcup_{n<N_x}L_{x,n}\
   \cup\ (L_{x,N_x}\setminus F_{x,N_x,0}).
$$
Omitting the distinguished fibre at level $N_x$ makes $B_x$
open. Together with $U$ these sets form a locally finite cover.
Each spine meets only its own $B_x$ among the lower portions,
and $P$ together with all layers above the respective $N_x$ is
an open neighbourhood of $P$ meeting none of them.

Each $B_x$ is covered by finitely many original members. Indeed,
one member containing $e_x$ covers all sufficiently low layers.
Each of the finitely many remaining layers can be covered by a
member meeting it and one more member for each of the finitely
many fibres missed. Intersecting $B_x$ with its chosen members
for every $x$ and keeping $U$ gives a locally finite open
refinement. $\blacksquare$
