---
value: true
status: lean
lean: instance
---
Because the order on $L$ is dense and conditionally complete, the closed interval $S = [a, b]$ with its order topology is densely and completely ordered. Suppose $S = U \cup V$ where $U$ and $V$ are disjoint nonempty open subsets of $S$. Exchanging $U$ and $V$ if necessary, assume $a \in U$, and choose $v \in V$. Let $A = \{x \in [a, v] : [a, x] \subseteq U\}$. Then $a \in A$ and $A$ is bounded above by $v$, so $s = \sup A$ exists in $[a, v]$. Every $t \in [a, s)$ lies below some $x \in A$, whence $[a, s) \subseteq U$.

If $s \in U$, then $s < v$ (since $v \in V$ and $U \cap V = \emptyset$). Because $U$ is open in $S$, there is $y \in (s, b]$ with $[s, y) \subseteq U$. By density of the order, choose $z$ with $s < z < \min(y, v)$; then $[a, z] = [a, s) \cup [s, z] \subseteq U$, so $z \in A$, contradicting $z > s$. If instead $s \in V$, then $a < s$ (since $a \in U$), and because $V$ is open in $S$ there is $w \in [a, s)$ with $(w, s] \subseteq V$. Since $w < s = \sup A$, there is $x \in A$ with $w < x \le s$; then $x \in U \cap V$, again a contradiction. Hence $S$ is connected. $\blacksquare$
