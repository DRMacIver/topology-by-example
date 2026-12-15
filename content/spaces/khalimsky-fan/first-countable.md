---
value: false
status: lean
lean: TopologyByExample.KhalimskyFan.not_firstCountableTopology
---
Suppose $(U_i)_{i \in \mathbb{N}}$ is a countable neighbourhood base at $\infty$. For each $i \in \mathbb{N}$, since $U_i$ is a neighbourhood of $\infty$, there exists $N_i \in \mathbb{N}$ such that $(i, n) \in U_i$ for all $n \ge N_i$. Set $f(i) = N_i + 1$. Then $B(f) = \{\infty\} \cup \{(i, n) : n \ge 2 N_i + 2\}$ is an open neighbourhood of $\infty$, so $U_i \subseteq B(f)$ for some $i$. Yet $(i, N_i) \in U_i \setminus B(f)$, a contradiction. $\blacksquare$
