---
value: true
status: lean
lean: instance
---
Use the [neighbourhoods constructed for local compactness](locally-compact.md).
Each $Q_w$ is connected because every relatively open neighbourhood
of $q_w$ in $Q_w$ is the whole set.

For consecutive children $j,j+1$, the sets $Q_{w[j]}$ and
$Q_{w[j+1]}$ share $e_{w,j}$. Their union over all children is
therefore connected. Its closure contains $p_w$ and both $r_w^b$
by the tail conditions. Adjoining these three points preserves
connectedness, as does adjoining $I_w$, since every neighbourhood
of $p_w$ contains $I_w$. This gives all of $Z_w$, including $J_w$
which already lies in $Q_{w[0]}$.

The same link $e_{w,j}$ belongs even to $Z_{w[j]}$ and
$Z_{w[j+1]}$. Thus every tail of these connected sets has
connected union. Adjoining $p_w$ and $I_w$ as before shows that
$P_w(N)$ is connected. Adding $r_w^b$ preserves connectedness since
every neighbourhood of this point contains $p_w$. The additional
$Q_{w[j]}$ in $S_w^b(N)$ each meet $P_w(N)$ in at least $Z_{w[j]}$.
Thus the basis sets at $r_w^b$ are connected too. Links are isolated.
$\blacksquare$
