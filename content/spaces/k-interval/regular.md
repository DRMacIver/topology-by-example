---
value: false
status: lean
lean: TopologyByExample.KInterval.not_regularSpace
---
The set $K = \{1/n : n = 1, 2, 3, \dots\}$ is contained in $I_K$ and is closed in the K-topology on $\mathbb{R}$, hence closed in $I_K$, and $0 \notin K$. Let $W$ and $V$ be open neighbourhoods of $K$ and $0$ in $I_K$, respectively. Since $0 \notin K$, $V$ contains $((-\varepsilon, \varepsilon) \setminus K) \cap [-2, 2]$ for some $\varepsilon > 0$. Choose an integer $n \ge 1$ with $1/n < \min(\varepsilon, 1)$. Since $1/n \in K \cap W$, there exists $\delta > 0$ such that $(1/n - \delta, 1/n + \delta) \cap [-2, 2] \subseteq W$. Because $K$ is countable, its complement is dense in the Euclidean topology, so there exists $z \notin K$ lying in both $(1/n - \delta, 1/n + \delta)$ and $(-\min(\varepsilon, 1), \min(\varepsilon, 1))$. Then $z \in W \cap V$. Thus $K$ and $0$ cannot be separated by disjoint open sets, and $I_K$ is not regular. $\blacksquare$
