---
value: false
status: lean
lean: TopologyByExample.CountableComplementExtension.not_locallyConnectedSpace
---
Let $K = \{1/n : n = 1, 2, 3, \dots\}$. It is countable, so it is closed, by the description of
the [open sets](results/open-sets.md), and $\mathbb{R} \setminus K$ is a neighbourhood of $0$. We
show that it contains no connected open set containing $0$, so $0$ has no neighbourhood base of
connected open sets and the space is not locally connected.

Let $V \subseteq \mathbb{R} \setminus K$ be open with $0 \in V$. Then $V = U \setminus C$ with
$U$ Euclidean open and $C$ countable, and there is $\varepsilon > 0$ with
$(-\varepsilon, \varepsilon) \subseteq U$. The interval $(0, \varepsilon)$ is uncountable, so it
contains a point $p \notin C$, and $p \in V$. Choose $n$ with $1/n < p$. Then $1/n \notin V$,
since $1/n \in K$. The sets $V \cap (-\infty, 1/n)$ and $V \cap (1/n, \infty)$ are open, since
Euclidean open sets are open; they are disjoint, they cover $V$, and they contain $0$ and $p$
respectively. So $V$ is not connected. $\blacksquare$
