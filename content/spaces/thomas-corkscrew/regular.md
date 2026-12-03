---
value: true
status: lean
lean: instance
references:
  - {source: steen-seebach-2e, locator: 'Example 94, item 4'}
---
We first show that the auxiliary space $Z$ is regular and the quotient map $q : Z \to X$ is closed, and then deduce that $X$ is regular.

*Regularity of $Z$.* Each copy $P_n$ is a clopen subspace of $Z$ homeomorphic to the [Thomas plank](../thomas-plank/index.md) $P$, which is regular (being an open subspace of the compact Hausdorff product $(\mathbb{R} \cup \{\infty\}) \times [0, \omega]$). The end $a^+$ has a neighbourhood base of clopen tails $\{a^+\} \cup \bigcup_{n \ge N} P_n$ ($N \in \mathbb{Z}$), and $a^-$ has a neighbourhood base of clopen tails $\{a^-\} \cup \bigcup_{n \le N} P_n$ ($N \in \mathbb{Z}$). Hence $Z$ is regular.

*The quotient map $q$ is closed.* Let $C \subseteq Z$ be closed. Its saturation $q^{-1}(q(C))$ agrees with $C$ at $a^-$ and $a^+$, and on each copy $P_n$ it equals the union of $C \cap P_n$ with the copies of the traces of $C$ on the shared top edge $H$ (from $P_{n+1}$ if $n$ is even, or $P_{n-1}$ if $n$ is odd) and on the shared right edge $K$ (from $P_{n-1}$ if $n$ is even, or $P_{n+1}$ if $n$ is odd). Because $H$ and $K$ are closed in $P$, each of these three pieces is closed in $P_n$, so $q^{-1}(q(C)) \cap P_n$ is closed in $P_n$. If $a^+ \notin C$, then $Z \setminus C$ contains $\bigcup_{n \ge N} P_n$ for some $N \in \mathbb{Z}$, and therefore $q^{-1}(q(C))$ misses $\bigcup_{n \ge N + 1} P_n$, so $Z \setminus q^{-1}(q(C))$ contains an open tail around $a^+$. The analogous tail condition holds at $a^-$. Thus $q^{-1}(q(C))$ is closed in $Z$, so $q(C)$ is closed in $X$.

*Regularity of $X$.* Let $x \in X$ and let $U \subseteq X$ be an open neighbourhood of $x$. The fibre $q^{-1}(\{x\})$ has size $1$ or $2$ and lies in the open set $q^{-1}(U)$. By regularity of $Z$, each point $z \in q^{-1}(\{x\})$ has an open neighbourhood $V_z \subseteq Z$ with $\overline{V_z} \subseteq q^{-1}(U)$; taking their union gives an open neighbourhood $V$ of $q^{-1}(\{x\})$ with $\overline{V} \subseteq q^{-1}(U)$. Because $q$ is closed, $W = X \setminus q(Z \setminus V)$ is an open neighbourhood of $x$ in $X$, and $W \subseteq q(V) \subseteq q(\overline{V}) \subseteq U$. Since $q(\overline{V})$ is closed in $X$, we have $\overline{W} \subseteq q(\overline{V}) \subseteq U$. Thus $X$ is regular. $\blacksquare$
