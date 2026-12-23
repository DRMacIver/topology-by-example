---
value: true
status: lean
lean: instance
---
The open subspace $Y$ is locally compact. For a closed set $C\subseteq[-1,1]$ and $n\ge 0$, the set
$$
Q=\{j_i:j\in C\}\cup\{t\in Y:t\ge n,\ f_i(t)\in C\}
$$
is compact, by the argument that [the space is compact](compact.md): the limit of an ultrafilter containing $Q$ is again in
$Q$, because $C$ is closed and $f_i$ is continuous. If $P_i(n,V)$ is a basic neighbourhood of $j_i$, choose a closed
neighbourhood $C$ of $j$ in $[-1,1]$ with $C\subseteq V$. Then the set $Q$ formed from $C$ and $n+1$ is a compact
neighbourhood of $j_i$ contained in $P_i(n,V)$. $\blacksquare$
