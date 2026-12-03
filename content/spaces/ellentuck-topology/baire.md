---
value: true
status: lean
lean: TopologyByExample.Ellentuck.instBaireSpace
---
Let $(U_n)_{n \in \mathbb{N}}$ be a sequence of dense open sets, and let $[s_0, A_0]$ be a nonempty basic open set (so $s_0 \subseteq A_0$). We construct recursively finite stems $s_n$ and infinite reservoirs $A_n$ such that $s_n \subseteq s_{n+1} \subseteq A_{n+1} \subseteq A_n$ and $[s_{n+1}, A_{n+1}] \subseteq U_n$ for every $n \in \mathbb{N}$, with $s_{n+1}$ containing an element strictly greater than $n$.

At step $n$, since $U_n$ is dense and $[s_n, A_n]$ is nonempty and open, choose a point $B_n \in U_n \cap [s_n, A_n]$. Because $U_n$ is open, there is a finite set $t_n \subseteq B_n$ such that $[t_n, B_n] \subseteq U_n$. Since $B_n$ is infinite, choose $k_n \in B_n$ with $k_n > n$, and set $s_{n+1} = s_n \cup t_n \cup \{k_n\}$ and $A_{n+1} = B_n$. Then $s_n \subseteq s_{n+1} \subseteq A_{n+1} \subseteq A_n$ and $[s_{n+1}, A_{n+1}] \subseteq [t_n, B_n] \subseteq U_n$.

The union $B = \bigcup_{n \in \mathbb{N}} s_n$ is infinite, because $k_n \in s_{n+1} \subseteq B$ and $k_n > n$ for every $n$. For any $m, n \in \mathbb{N}$, if $m \le n$ then $s_m \subseteq s_n \subseteq A_n$, while if $m > n$ then $s_m \subseteq A_m \subseteq A_n$; hence $s_n \subseteq B \subseteq A_n$ for every $n$. Thus $B \in [s_n, A_n]$ for every $n$, so $B \in [s_0, A_0] \cap \bigcap_{n \in \mathbb{N}} U_n$. Therefore $\bigcap_{n \in \mathbb{N}} U_n$ is dense. $\blacksquare$
