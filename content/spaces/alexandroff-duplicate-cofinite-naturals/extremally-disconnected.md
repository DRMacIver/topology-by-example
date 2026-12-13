---
value: false
status: lean
lean: TopologyByExample.AlexandroffDuplicate.not_extremallyDisconnected_cofiniteNat
---
Let $E = \{2k : k \in \mathbb{N}\}$ be the set of even natural numbers, and set
$U = o[E] \subseteq D(X)$. Every outer singleton is open, so $U$ is open in $D(X)$.

Any basic open neighbourhood $B(V, F)$ of $i(0)$ has $V \subseteq \mathbb{N}$ cofinite
and $F \subseteq \mathbb{N}$ finite, so $E \setminus (V^c \cup F)$ is nonempty, giving an
even $n$ with $o(n) \in B(V, F) \cap U$. Thus $i(0) \in \overline{U}$.

If $\overline{U}$ were open, it would contain a basic open neighbourhood $B(V, F)$ of
$i(0)$ with $V$ cofinite and $F$ finite. Since the set of odd natural numbers is infinite,
there is an odd $n \in V \setminus F$, so $o(n) \in B(V, F) \subseteq \overline{U}$.
Because $\{o(n)\}$ is open, $o(n) \in U = o[E]$, contradicting that $n$ is odd. Therefore
$\overline{U}$ is not open, and $D(X)$ is not
[extremally disconnected](../../properties/extremally-disconnected.md). $\blacksquare$
