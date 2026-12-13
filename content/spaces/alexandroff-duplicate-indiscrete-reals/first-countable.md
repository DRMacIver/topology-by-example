---
value: false
status: lean
lean: TopologyByExample.AlexandroffDuplicate.not_firstCountableTopology_indiscreteReal
---
Suppose $D(X)$ were [first countable](../../properties/first-countable.md), and let
$\{B_n : n \in \mathbb{N}\}$ be a countable neighbourhood base at $i(0)$. Since the only
nonempty open set of the indiscrete real line is $\mathbb{R}$, each $B_n$ contains a
basic open neighbourhood $B(\mathbb{R}, F_n)$ for some finite set $F_n \subseteq \mathbb{R}$.

The union $\bigcup_{n \in \mathbb{N}} F_n$ is countable, while $\mathbb{R}$ is
uncountable, so there exists $y \in \mathbb{R} \setminus \bigcup_{n \in \mathbb{N}} F_n$.
Then $D(X) \setminus \{o(y)\}$ is an open neighbourhood of $i(0)$, so it must contain
$B_n$ for some $n$. However, $o(y) \in B(\mathbb{R}, F_n) \subseteq B_n$, a
contradiction. Hence $D(X)$ is not first countable. $\blacksquare$
