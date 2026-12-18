---
value: true
status: lean
lean: TopologyByExample.CircleDoubledSequence.injectivelyPathConnectedSpace
---
## Proof

Let $x, y \in X$ be distinct.

*Case 1: $\pi(x) \ne \pi(y)$.* Traverse one of the two arcs of $S^1$ from $\pi(x)$ to $\pi(y)$, lifting its endpoints to $x$ and $y$ respectively and keeping all interior points on $S^1$. Because an open neighbourhood of $t_n$ contains all points of $S^1$ sufficiently close to $q_n$ other than $q_n$ itself, this map is continuous at both endpoints as well as on $(0, 1)$, and it is injective since the underlying circle arc is injective.

*Case 2: $\{x, y\} = \{q_n, t_n\}$ for some $n \in \mathbb{N}$.* Traverse the full circle starting at $q_n$ and returning to $q_n$ via $s \mapsto e^{i(\theta_n + 2\pi s)}$ for $s \in (0, 1)$, replacing the endpoint at $s = 0$ by $x$ and the endpoint at $s = 1$ by $y$. This is continuous at $0$ and $1$ for the same reason, and injective because the interior maps bijectively onto $S^1 \setminus \{q_n\}$ while the endpoints are the distinct points $q_n$ and $t_n$.

Thus every pair of distinct points is joined by an injective path, so $X$ is injectively path connected. $\blacksquare$
