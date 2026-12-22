---
value: true
status: lean
lean: TopologyByExample.Escaping.Base.strategicRothberger
lean_proof: TopologyByExample.Escaping.Base.strategicRothberger (TopologyByExample.Escaping.auxiliary required_pos_diamond)
---
Fix an ordinal $i$ and heights $r_n<1$ increasing to $1$. For each $n$
choose a point $p_n$ in the fibre over $i$ at height greater than $r_n$.
Let $L_n$ be the set of points of $X$ at height at most $r_n$, so that
$X=\bigcup_n L_n$.

An open set $U$ containing $p_n$ contains every point of $L_n$ outside
the fibres over some compact set $C\subseteq Y$. This set $C$ is
countable, as finitely many of the countable sets $D_i$ cover it. For each
$j\in C$ take a point $q_j$ over $j$ at height greater than $r_n$. An open
set containing $q_j$ contains all points of $L_n$ in the fibre over $j$.

The second player divides the rounds into infinitely many infinite
sequences, one for each $n$. In the first round of the $n$th sequence the
player chooses a member $U$ of the cover containing $p_n$. In the later
rounds of this sequence the player goes through the countably many points
$q_j$ for this $U$, choosing a member containing each in turn. Points are
repeated if there are only finitely many, and the choices are arbitrary if
there are none. Together
these choices cover $L_n$, and hence all the choices cover $X$.
$\blacksquare$
