---
value: true
status: lean
lean: instance
---
The argument is the one for [the branch space over ω₁](../branch-space/semiregular.md), with one change. A node $t$ gives the regular open set $\{t\}$ as there. Given an ordinal $a$ and an open set $W \ni a$, choose $m$ such that $W$ contains every ordinal $b \le a$ whose code agrees with $c(a)$ in the first $m$ places, and let $P$ be the countable set of these ordinals. Each $b \in P$ lies in $W$, so there is $m(b)$ with $b_k(b) \in W$ for $k \ge m(b)$. Choose thresholds $e(b) \ge m(b)$ for $b \in P$ as in the branch space, with $P$ in place of the ordinals $\le a$, and put $N = \{b_k(b) : b \in P,\ k \ge e(b)\}$ and $V = P \cup N$.

The set $V$ is open: an ordinal $b \in P$ has $b_k(b) \in N$ for $k \ge e(b)$, and every ordinal $b' \le b$ whose code agrees with $c(b)$ in the first $m$ places agrees with $c(a)$ there, so $b' \in P$. Also $a \in V \subseteq W$. The tail lemma proved for the branch space applies verbatim to $P$: if the nodes $z|_k$ lie in $N$ for all large $k$, then $z = c(b)$ for some $b \in P$. As there, a node in $\overline{V}$ lies in $N$, and an ordinal $\gamma$ in the interior of $\overline{V}$ has $b_k(\gamma) \in N$ for all large $k$, hence $c(\gamma) = c(b)$ for some $b \in P$ and $\gamma = b \in V$. So $\operatorname{int} \overline{V} \subseteq V \subseteq W$. $\blacksquare$
