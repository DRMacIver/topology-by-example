---
value: false
status: lean
lean: TopologyByExample.HausdorffBranchSpace.not_regularSpace
---
For an ordinal $a$ and $m\in\mathbb N$ let $N_m(a)$ be the set of all ordinals whose code agrees with $c(a)$ in the first $m$ places.

*An auxiliary ordinal.* We choose an ordinal $a$ such that every $N_m(a)$ is uncountable, and such that for every ordinal $d$ and every $m$ there is an ordinal $e\le a$ in $N_m(d)$. For each finite binary string $s$ that is an initial segment of some code choose an ordinal whose code extends $s$, and let $\beta$ be an upper bound of these countably many ordinals. There are countably many strings $s$ for which only countably many codes extend $s$. So only countably many ordinals have a code that extends one of these strings, and we can take $a>\beta$ to be none of them.

*Closed sets.* For $m\in\mathbb N$ let $F_m$ be the set of all ordinals $d>a$ in $N_m(a)$. This set is closed. Indeed, it contains no node. If $e\le a$, no ordinal $b\le e$ is in $F_m$. If $e>a$ and $e\notin F_m$, no ordinal whose code agrees with $c(e)$ in the first $m$ places is in $F_m$.

*Closures of neighbourhoods.* Let $G$ be an open set that contains $F_m$. We show that $a\in\overline G$. Let $O$ be an open set that contains $a$. There is $n\ge m$ such that all $b\le a$ in $N_n(a)$ are in $O$. As $N_n(a)$ is uncountable, it contains an ordinal $d>a$, and $d\in F_m\subseteq G$. So there is $k\ge n$ such that all $b\le d$ in $N_k(d)$ are in $G$. Choose $e\le a$ in $N_k(d)$. Then $e\in G$ since $e\le d$, and $e\in O$ since $e\in N_n(d)=N_n(a)$. Hence $O$ meets $G$.

The point $a$ is not in the closed set $F_0$, but it is in the closure of every open set that contains $F_0$. So the space is not regular. $\blacksquare$
