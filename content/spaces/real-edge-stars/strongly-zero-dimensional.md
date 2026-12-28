---
value: false
status: lean
lean: TopologyByExample.RealStars.not_stronglyZeroDimensional
lean_proof: TopologyByExample.RealStars.not_stronglyZeroDimensional false
---
Send $r_t$ and $p_t$ to $t$, and each point of the edge
$e=(x,y,k,m)$ to $y$. This real-valued map is continuous.
At a root $r_t$ the neighbourhood of depth $n$ maps into the
ball of radius $1/(n+1)$ about $t$, and on each edge the map
is constant.

Let $U$ be clopen and $r_x\in U$. Choose depth $k$ witnessing
openness there. If $|x-y|<1/(k+1)$ and $r_y\notin U$, choose
depth $m$ witnessing openness of the complement at $r_y$.
Then the edge $e=(x,y,k,m)$ has $L_e\subseteq U$ and
$R_e\subseteq U^c$. Hence $a_e\in U$ and $b_e\in U^c$,
as every neighbourhood of either point meets the corresponding
row. But $U$ and $U^c$ must now both contain a tail of $M_e$.

Thus $\{x:r_x\in U\}$ is open in $\mathbb R$. Applying the same
argument to $U^c$ shows it is also closed. By connectedness
$U$ cannot distinguish $r_0$ and $r_1$. In particular the
two disjoint zero sets given by the fibres at $0$ and $1$
have no clopen separator. $\blacksquare$
