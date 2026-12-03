---
value: false
status: lean
lean: TopologyByExample.SolomonScattered.not_zeroDimensionalSpace
sources:
- {source: solomon-1976-scattered, locator: "Claim 3, p. 240"}
---
Suppose $U \subseteq X$ is a clopen neighbourhood of the apex $o$ contained in the open neighbourhood $f^{-1}((1/2, 1])$. Let $A = U \cap (0, 1)$ be the isolated trace of $U$, and let $\overline{A}$ denote its closure in the Euclidean topology on $\mathbb{R}$. Because $U \subseteq f^{-1}((1/2, 1])$, we have $A \subseteq (1/2, 1)$ and hence $\overline{A} \subseteq [1/2, 1]$. Because $o \in U$ and $U$ is open in $X$, there is $a \in (0, 1)$ with $(a, 1) \subseteq A$. Set
$$
D = (0, 1) \setminus \overline{A}, \qquad t = \sup D.
$$
Since $1/4 \in D$ and $D \subseteq (0, a]$, we have $1/4 \le t \le a$, so $0 < t < 1$. Because $D$ is open in the Euclidean topology, every point of $D$ lies strictly below $t$, and every point of $(t, 1)$ belongs to $\overline{A}$.

We claim that for every $l < t$, there is $x \in (l, t)$ with $x \notin A$ and $2t - x \in A$. Set $k = \max(l, 2t - 1) < t$. By definition of $t = \sup D$, there is $y \in D \cap (k, t)$. The set $W = D \cap (k, t)$ is open in the Euclidean topology and contains $y$, so its reflection $V = \{2t - u : u \in W\}$ is a Euclidean-open neighbourhood of $2t - y$. Since $2t - 1 \le k < y < t$, we have $2t - y \in (t, 1) \subseteq \overline{A}$, so $V$ meets $A$ at some point $z \in V \cap A$. Then $x = 2t - z$ lies in $W \subseteq D$, giving $l < x < t$, $x \notin A$ (since $x \notin \overline{A}$), and $2t - x = z \in A$.

Using this claim, choose a strictly increasing sequence in $(t - i_t, t)$ converging to $t$ in the Euclidean topology whose terms $x$ all satisfy $x \notin A$ and $2t - x \in A$. By maximality of $\mathcal{F}_t$, some $s \in \mathcal{F}_t$ meets the range of this sequence infinitely often. If $p_{t, s} \in U$, openness of $U$ in $X$ forces cofinitely many points of $s$ to lie in $A$, contradicting that $s$ meets $(0, 1) \setminus A$ infinitely often. If $p_{t, s} \notin U$, openness of $X \setminus U$ in $X$ forces cofinitely many points of $s^*$ to lie outside $A$, contradicting that $s^*$ meets $A$ infinitely often. Thus $f^{-1}((1/2, 1])$ contains no clopen neighbourhood of $o$, and $X$ is not zero-dimensional. $\blacksquare$
