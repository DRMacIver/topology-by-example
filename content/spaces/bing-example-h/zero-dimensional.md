---
value: true
status: lean
lean: instance
---
## Proof

For any coordinate $q \in Q$ and $b \in \{0, 1\}$, the parity set $P(q, b) = \{y \in X : y(q) \equiv b \pmod{2}\}$ is clopen: points outside $M$ are isolated, and for each $x_p \in M$ the spike $N(p, \{q\}, 0)$ lies in $P(q, b)$ if $x_p \in P(q, b)$ and in its complement otherwise.

Every basic spike $N(p, F, n)$ at a distinguished point $x_p$ contains the smaller spike $S = N(p, F \cup \{\{p\}\}, n)$, which is clopen. Indeed, $S$ is open and satisfies $S \subseteq P(\{p\}, 1)$. Any $x_r \in M$ with $r \ne p$ has $x_r(\{p\}) = 0$, so $P(\{p\}, 0)$ is an open neighbourhood of $x_r$ disjoint from $S$, and every point of $(X \setminus M) \setminus S$ is isolated. Hence $X \setminus S$ is open as well.

At an isolated point $y \in X \setminus M$, the singleton $\{y\}$ is open, and it is also closed: every other point of $X \setminus M$ is isolated, and at each $x_p \in M$ the spike $N(p, \emptyset, y(\emptyset))$ avoids $y$. Thus the clopen sets form a base for the topology on $X$. $\blacksquare$
