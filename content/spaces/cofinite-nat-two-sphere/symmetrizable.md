---
value: true
status: lean
lean: TopologyByExample.CofiniteNatTwoSphere.symmetrizable
---
Define a decreasing sequence of symmetric ball systems $B_k$ by setting
$$B_k(a) = B_{S^2}\!\left(a, \frac{1}{k+1}\right) \cup \{m \in \mathbb{N} : k \le m\} \qquad (a \in S^2),$$
$$B_k(n) = \{n\} \cup E_{k,n} \cup \{m \in \mathbb{N} : k \le \max(n, m)\} \qquad (n \in \mathbb{N}),$$
where $E_{k,n}$ is $S^2$ if $k \le n$ and $\emptyset$ otherwise. Each $B_k$ is reflexive, symmetric and antitone in $k$, and $\bigcap_k B_k(x) = \{x\}$. If $U$ is nonempty open, then for $a \in U \cap S^2$ choose $k$ large enough that the metric ball of radius $1/(k+1)$ around $a$ lies in $U$ and every $m \ge k$ lies in $U$, giving $B_k(a) \subseteq U$; for $n \in U \cap \mathbb{N}$ choose $k = \max(k_2, n + 1)$ where every $m \ge k_2$ lies in $U$, so $B_k(n)$ avoids $S^2$, and for any $m \in B_k(n) \cap \mathbb{N}$ either $m = n$ or $m \ge k \ge k_2$, giving $B_k(n) \subseteq U$. Conversely, if $U$ contains a ball $B_k(x)$ around each of its points, then $U \cap S^2$ is open in $S^2$, and whenever $U$ is nonempty picking any $x_0 \in U$ gives a ball $B_{k_{x_0}}(x_0) \subseteq U$ containing all $m \ge k_{x_0}$ in $\mathbb{N}$, so $\mathbb{N} \setminus U$ is finite. $\blacksquare$
