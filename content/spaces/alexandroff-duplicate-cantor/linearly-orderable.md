---
value: false
status: lean
lean: TopologyByExample.AlexandroffDuplicateCantor.not_linearlyOrderable
---
Suppose $X$ carried the order topology of a linear order. Since $K = C \times \{0\}$ is compact, $K$ inherits its subspace topology as the order topology of the restricted linear order. Being second countable, $K$ has only countably many jumps $(a, b)$ (pairs $a < b$ in $K$ with no point of $K$ strictly between them). Every isolated point $p \in X \setminus K$ lies either strictly below $\min K$, strictly above $\max K$, or in the open interval $(a, b)$ of some jump of $K$. In a first-countable compact linearly ordered space, any open interval consisting solely of isolated points with limit points only at its endpoints is countable. Since there are only countably many such intervals, $X \setminus K$ would be countable, contradicting $|X \setminus K| = |C| = \mathfrak{c}$. $\blacksquare$
