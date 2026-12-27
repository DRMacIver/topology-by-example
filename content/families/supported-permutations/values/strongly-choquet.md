---
property: strongly-choquet
value: true
when: [contains]
status: lean
lean: TopologyByExample.PointwisePerm.Data.strong
lean_proof: 'TopologyByExample.PointwisePerm.Data.strong d h_contains'
---
At a move $(g_n,U_n)$ choose a cylinder $[g_n;F_n]$ inside $U_n$.
Reply with the cylinder at $g_n$ testing
$$
F_n\cup g_n[F_n]\cup g_n^{-1}[F_n].
$$
The next input set $F_{n+1}$ must include every point just tested.
Indeed, at any omitted input a [fresh transposition](../results/local-cardinals.md)
would change the value while leaving all prescribed values unchanged.

On $S=\bigcup_n F_n$ both forward and inverse values eventually
stabilize, and their eventual values belong to $S$. The limiting
maps on $S$ are mutually inverse. Extend the limiting permutation
by the identity on $I\setminus S$. Since $S$ is countable this
gives a member of $G$ lying in every $U_n$. $\blacksquare$
