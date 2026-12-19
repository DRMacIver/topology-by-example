---
value: true
status: lean
lean: TopologyByExample.FiniteColour.countablyMetacompact
lean_proof: TopologyByExample.FiniteColour.countablyMetacompact (w := true)
---
Assign distinct natural number labels to the members of a countable
open cover. For each $i$ choose a cover member $U_i$ containing $x_i$.
Let $c(i)$ be its label. Use the open sets
$$
V_U=U\cap\bigcup_{i:U_i=U} N(i,\{c\})
$$
for cover members $U$, together with $D$ and the singletons $\{d_M\}$.
These form an open refinement, since a member containing $b$ contains
$D$. Each $x_i$ belongs just to $V_{U_i}$ and $b$ belongs only to $D$.
If $d_M$ belongs to $V_U$, then $c[M]$ is finite and the label of $U$
belongs to $c[M]$. Thus only finitely many $V_U$ can contain $d_M$,
giving point-finiteness. $\blacksquare$
