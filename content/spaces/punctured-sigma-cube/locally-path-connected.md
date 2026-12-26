---
value: true
status: lean
lean: TopologyByExample.PuncturedSigmaCube.locallyPathConnectedSpace
---
Let $x \in X$ and let $U \subseteq X$ be an open neighbourhood of $x$. Choose a finite set $F \subseteq \Lambda$ and open sets $W_i \subseteq [0, 1]$ ($i \in F$) such that $x \in \{y \in X : \forall i \in F,\, y(i) \in W_i\} \subseteq U$. Since $x \in X$, pick a coordinate $i_0 \in \Lambda$ with $x(i_0) > 0$, and put $F' = F \cup \{i_0\}$. For each $i \in F'$, choose $r_i > 0$ such that the open ball $B(x(i), r_i)$ in $[0, 1]$ lies inside $W_i$ (if $i \in F$) and inside $(0, 1]$ (if $i = i_0$).

Then $N = \{y \in X : \forall i \in F',\, |y(i) - x(i)| < r_i\}$ is an open neighbourhood of $x$ contained in $U$. For every $y \in N$, the straight-line path $\gamma(t) = (1 - t) x + t y$ ($t \in I$) stays inside $X$ because $\operatorname{supp}(\gamma(t)) \subseteq \operatorname{supp}(x) \cup \operatorname{supp}(y)$ is countable and $\gamma(t)(i_0) = (1 - t) x(i_0) + t y(i_0) > 0$. Moreover, $|\gamma(t)(i) - x(i)| = t |y(i) - x(i)| < r_i$ for each $i \in F'$, so $\gamma(t) \in N \subseteq U$ for all $t \in I$. Thus $N$ lies in the path component of $x$ in $U$. $\blacksquare$
