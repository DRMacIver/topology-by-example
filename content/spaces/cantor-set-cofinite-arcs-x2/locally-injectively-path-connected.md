---
value: true
status: lean
lean: TopologyByExample.CantorCofiniteArcs.locallyInjectivelyPathConnectedSpace
---
Let $U \subseteq X$ be open and $x \in U$.

*Case $x \notin K$.* The open neighbourhood $W = U \cap G(x)$ of $x$ lies in $U$ and has finite complement $F$ in $G(x)$. Because $G(x)$ contains a nonempty Euclidean open interval around any of its points, for any distinct $p, q \in W$ there is a nonempty open subinterval $(c, d) \subseteq G(x) \setminus (F \cup \{p, q\})$. Mapping $0 \mapsto p$, $1 \mapsto q$, and $t \in (0, 1) \mapsto c + (d - c)t$ gives an injective map $I \to W$, which is continuous because $W$ carries the cofinite topology. Thus $W$ is injectively path connected.

*Case $x \in K$.* Choose $a \le x \le b$ and $B = [a, b] \cup G(a) \cup G(b)$ as in the proof that $X$ has a [compact open basis](compact-open-basis.md), so $B$ is an open neighbourhood of $x$ contained in $U$. Because $B$ is an order-connected subset of $I$, the linear path in $I$ between any two distinct points of $B$ remains inside $B$ and is continuous and injective into $B$. Thus $B$ is injectively path connected. $\blacksquare$
