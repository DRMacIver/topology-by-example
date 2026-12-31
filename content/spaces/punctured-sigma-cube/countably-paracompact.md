---
value: false
status: lean
lean: TopologyByExample.PuncturedSigmaCube.not_countablyParacompactSpace
---
For each $n \in \mathbb{N}$, define the closed subset
$$
F_n = \left\{x \in X : \forall i \in \Lambda,\ x(i) \le \frac{1}{n + 1}\right\}.
$$
Then $F_0 \supseteq F_1 \supseteq \cdots$, and $\bigcap_{n \in \mathbb{N}} F_n = \emptyset$ because every point of $X$ has at least one strictly positive coordinate. Suppose for contradiction that $X$ is countably paracompact. Then by [the decreasing closed sets condition](../../theorems/countably-paracompact-decreasing-closed-sets.md), there exist open sets $G_n \supseteq F_n$ ($n \in \mathbb{N}$) such that $\bigcap_{n \in \mathbb{N}} \overline{G_n} = \emptyset$.

Fix an injection $\alpha : \mathbb{N} \to \Lambda$. For each $n, k \in \mathbb{N}$, let $e_{n, k} \in X$ be the point equal to $1 / (n + 1)$ at coordinate $\alpha(k)$ and $0$ elsewhere; then $e_{n, k} \in F_n \subseteq G_n$. Since $G_n$ is open, choose a finite set $S_{n, k} \subseteq \Lambda$ such that every $z \in X$ agreeing with $e_{n, k}$ on $S_{n, k}$ belongs to $G_n$. The set $C = \alpha(\mathbb{N}) \cup \bigcup_{n, k \in \mathbb{N}} S_{n, k}$ is countable, while $\Lambda$ is uncountable, so we may pick $\gamma \in \Lambda \setminus C$.

Let $p \in X$ be the indicator function of $\{\gamma\}$. We show that $p \in \overline{G_n}$ for every $n \in \mathbb{N}$, contradicting $\bigcap_n \overline{G_n} = \emptyset$. Let $W$ be a basic open neighbourhood of $p$, determined by a finite set $T \subseteq \Lambda$ of coordinates. Because $\alpha$ is injective and $T$ is finite, choose $k \in \mathbb{N}$ with $\alpha(k) \notin T$, and define $z \in X$ to agree with $e_{n, k}$ except that $z(\gamma) = 1$. Since $\gamma \notin S_{n, k}$, $z$ agrees with $e_{n, k}$ on $S_{n, k}$, so $z \in G_n$; since $\alpha(k) \notin T$, $z$ agrees with $p$ on $T$, so $z \in W$. Hence $W \cap G_n \ne \emptyset$. $\blacksquare$
