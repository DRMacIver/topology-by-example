---
value: true
status: lean
lean: instance
references:
  - {source: steen-seebach-2e, locator: 'Example 90, items 1–2'}
---
We prove that the pre-gluing space $Z$ is regular, that the quotient map $q : Z \to X$ is closed, and finally that $X$ is regular.

*The space $Z$ is regular.* Each copy $P_n$ is clopen in $Z$ and homeomorphic to the deleted Tychonoff plank $P$, which is regular (as a subspace of the compact Hausdorff Tychonoff plank). At $a^+$, the sets $\{a^+\} \cup \bigcup_{n \ge N} P_n$ ($N \in \mathbb{Z}$) are clopen and form a neighbourhood base, and symmetrically $\{a^-\} \cup \bigcup_{n \le N} P_n$ ($N \in \mathbb{Z}$) form a clopen neighbourhood base at $a^-$. Every point of $Z$ therefore has a neighbourhood base of closed sets, so $Z$ is regular.

*The quotient map $q : Z \to X$ is closed.* Let $C \subseteq Z$ be closed. To show that $q(C)$ is closed in $X$, we verify that $q^{-1}(q(C))$ is closed in $Z$. On each $P_n$, the set $q^{-1}(q(C)) \cap P_n$ is the union of three sets: $C \cap P_n$, the copy of $C \cap (\{m_H\} \times H)$ transported from the adjacent plank $P_{m_H}$ glued to $P_n$ along $H$ ($m_H = n + 1$ for even $n$, $m_H = n - 1$ for odd $n$), and the copy of $C \cap (\{m_K\} \times K)$ transported from the adjacent plank $P_{m_K}$ glued to $P_n$ along $K$ ($m_K = n - 1$ for even $n$, $m_K = n + 1$ for odd $n$). Since $H$ and $K$ are closed in $P$ and $C$ meets every plank in a closed set, all three pieces are closed in $P_n$, so their union is closed in $P_n$.

For the ends: if $a^+ \notin q^{-1}(q(C))$, then $a^+ \notin C$, so $C$ is disjoint from $\bigcup_{n \ge N} P_n$ for some $N \in \mathbb{Z}$. Because identifications only link adjacent indices, $q^{-1}(q(C))$ is then disjoint from $\bigcup_{n \ge N + 1} P_n$. Symmetrically, if $a^- \notin q^{-1}(q(C))$, then $q^{-1}(q(C))$ is disjoint from $\bigcup_{n \le N - 1} P_n$ for some $N \in \mathbb{Z}$. Hence $q^{-1}(q(C))$ is closed in $Z$, and $q$ is closed.

*The corkscrew $X$ is regular.* Let $x \in X$ and let $O \subseteq X$ be an open neighbourhood of $x$. The fibre $q^{-1}(\{x\})$ has at most two points (so it is finite) and lies inside the open set $q^{-1}(O) \subseteq Z$. By regularity of $Z$, choose for each $z \in q^{-1}(\{x\})$ an open neighbourhood $V_z \subseteq Z$ with $\overline{V_z} \subseteq q^{-1}(O)$, and put $V = \bigcup_{z \in q^{-1}(\{x\})} V_z$. Then $V$ is open in $Z$, contains $q^{-1}(\{x\})$, and satisfies $\overline{V} = \bigcup_{z \in q^{-1}(\{x\})} \overline{V_z} \subseteq q^{-1}(O)$ because the union is finite. Set $W = X \setminus q(Z \setminus V)$. Because $q$ is a closed map, $W$ is open in $X$; because $q^{-1}(\{x\}) \subseteq V$, we have $x \in W$; and because $W \subseteq q(V) \subseteq q(\overline{V}) \subseteq O$ with $q(\overline{V})$ closed in $X$, we obtain $\overline{W} \subseteq q(\overline{V}) \subseteq O$. Thus $X$ is regular. $\blacksquare$
