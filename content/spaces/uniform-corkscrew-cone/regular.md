---
value: true
status: lean
lean: instance
---
We show that every point of $C(X)$ has a neighbourhood base of closed sets.

*At a positive-height point $(x, t) \in X \times (0, 1]$.* Let $U \subseteq C(X)$ be an open neighbourhood of $(x, t)$. Because $X \times (0, 1]$ is open with the product topology, choose an open neighbourhood $V \subseteq X$ of $x$ and numbers $0 < a \le t \le b \le 1$ together with a relatively open interval $J \subseteq (0, 1]$ such that $t \in J \subseteq [a, b]$ and $V \times [a, b] \subseteq U$. Since $X$ is [regular](../tychonoff-corkscrew/regular.md), pick an open neighbourhood $W \subseteq X$ of $x$ with $\overline{W} \subseteq V$. Then $W \times J$ is an open neighbourhood of $(x, t)$ in $C(X)$ contained in $F = \overline{W} \times [a, b] \subseteq U$. Moreover, $F$ is closed in $X \times (0, 1]$ and disjoint from the open neighbourhood $\{v\} \cup \bigl(X \times (0, a)\bigr)$ of $v$, so $F$ is closed in $C(X)$.

*At the apex $v$.* Let $U \subseteq C(X)$ be an open neighbourhood of $v$. By definition of the topology, $X \times (0, \varepsilon) \subseteq U$ for some $\varepsilon \in (0, 1]$. Set $W = \{v\} \cup \bigl(X \times (0, \varepsilon/2)\bigr)$ and $F = \{v\} \cup \bigl(X \times (0, \varepsilon/2]\bigr)$. Then $W$ is an open neighbourhood of $v$, $W \subseteq F \subseteq U$, and $C(X) \setminus F = X \times (\varepsilon/2, 1]$ is open in $C(X)$, so $F$ is closed in $C(X)$.

Therefore $C(X)$ is regular. $\blacksquare$
