---
value: false
status: lean
lean: TopologyByExample.Gustin.not_semiregular
---
## Proof

Suppose $V$ is a regular open neighbourhood of the empty word $e$ contained in the open set $Y$ of word points. Choose $k \in \mathbb{Z}_{>0}$ with $U_k(e) \subseteq V$, fix $a \ge k$, and set $t = (a, a) \in Y$. Choose $n \in \mathbb{Z}_{>0}$ large enough that $q = p(\{e, t\})^n \ge k$, and put $z = (n, \{e, t\})$.

The point $z$ lies in $\overline{U_k(e)} \subseteq \overline{V}$, because every basic neighbourhood $\{z\} \cup U_j(q) \cup U_j(tq)$ of $z$ contains the even-length word $(q, b) \in U_k(e)$ for any $b \ge \max\{j, k\}$. Moreover, consider the basic neighbourhood $N = \{z\} \cup U_k(q) \cup U_k(tq)$ of $z$: every word in $U_k(q)$ begins with $q \ge k$ and every word in $U_k(tq)$ begins with $(a, a, q)$, with all subsequent letters at least $k$, so every word in $N \setminus \{z\}$ has all letters at least $k$ and therefore belongs to $U_k(e) \subseteq V$. Together with $z \in \overline{V}$, this gives $N \subseteq \overline{V}$, whence $z \in \operatorname{int}(\overline{V}) = V$, contradicting $V \subseteq Y$. Thus the regular open sets do not form a base at $e$. $\blacksquare$
