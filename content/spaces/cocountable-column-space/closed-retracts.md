---
value: false
status: lean
lean: TopologyByExample.CocountableColumnSpace.not_closedRetracts
---
Let $A = Y \setminus (\{0\} \cup D_0)$ and define $f : Y \to Y$ by $f(0) = 1$,
$f(0, n) = (1, n)$ for every $n \in \mathbb{N}$, and $f(x) = x$ for every $x \in A$. Then $f$ maps
$Y$ into $A$ and fixes $A$ pointwise.

To see that $f$ is continuous, let $U \subseteq Y$ be open and suppose $a \in f^{-1}(U) \cap F$.
Then $f(a) \in U \cap F$, so $F \setminus U$ is countable and $U$ contains a tail of $D_b$ for every
$b \in U \cap F$. Now $F \setminus f^{-1}(U) \subseteq \{0\} \cup (F \setminus U)$ is countable. For
$b \in f^{-1}(U) \cap F$: if $b = 0$, then $1 \in U \cap F$, so $U$ contains a tail of $D_1$ and
hence $f^{-1}(U)$ contains a tail of $D_0$; if $b \ne 0$, then $b \in U \cap F$ and $f$ fixes $D_b$,
so $f^{-1}(U)$ contains a tail of $D_b$. Thus $f^{-1}(U)$ is open.

However, $A$ is not closed: its complement $\{0\} \cup D_0$ contains $0 \in F$ while omitting the
uncountable set $F \setminus \{0\}$, so it is not open. Therefore $Y$ does not have
[closed retracts](../../properties/closed-retracts.md). $\blacksquare$
