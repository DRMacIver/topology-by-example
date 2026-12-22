---
value: false
status: lean
lean: TopologyByExample.FiniteSubsetOrder.CountablyClosed.not_piCharacter
---
Let $p=(\varnothing,0)$ and suppose that $p$ has a countable local
$\pi$-base. It is nonempty, so list its members as $V_0,V_1,\dots$, with repetitions if necessary. The complement of $V_n$
lies in ${\downarrow}N_n$ for a countable $N_n$. By the observation in the
[description](index.md) applied to $\varnothing$ and the first coordinates of the members of
$N_n$, there is $s_n\in G$ with $(s_n,3)\in V_n$ and $s_n\notin D_{03}$. The second condition
says that $p\not\le(s_n,3)$. So the complement of ${\downarrow}\{(s_n,3):n\ge0\}$ is an open
neighbourhood of $p$. It contains no $V_n$, because it omits $(s_n,3)$. This is a contradiction. $\blacksquare$
