---
value: true
status: lean
lean: instance
---
For a point $x$ other than the apex let $b(x)$ be its smallest open neighbourhood: $b(v) = \{v\}$ for a vertex and $b(e(A, n)) = S(A, n)$ for an edge point. A vertex $v(A, n)$ lies only in $b(v(A, n))$, $S(A, n)$ and (if $n \ge 1$) $S(A, n - 1)$, so a set with at most three points meets at most nine of the sets $b(x)$.

Let $Y \subseteq X$ and let $\mathcal{U}$ be a cover of $Y$ by sets open in $Y$. For $x \in Y$ other than the apex, $b(x) \cap Y$ is contained in every member of $\mathcal{U}$ that contains $x$.

*If the apex is not in $Y$.* The family $\{b(x) \cap Y : x \in Y\}$ is an open cover of $Y$ refining $\mathcal{U}$. A point $y \in Y$ has the neighbourhood $b(y) \cap Y$, which has at most three points and so meets at most nine members.

*If the apex is in $Y$.* Choose $U_0 \in \mathcal{U}$ containing the apex, and $N$ with $T_N \cap Y \subseteq U_0$. Every point of $Y \setminus U_0$ has height less than $N$. Take the family consisting of $U_0$ and the sets $b(x) \cap Y$ for $x \in Y \setminus U_0$. It is an open cover of $Y$ refining $\mathcal{U}$. Each set $b(x)$ with $x$ of height less than $N$ consists of points of height at most $N$, so the neighbourhood $T_{N+1} \cap Y$ of the apex meets only the member $U_0$. Any other point $y \in Y$ has the neighbourhood $b(y) \cap Y$, which meets at most ten members.

In both cases the refinement is locally finite in $Y$. $\blacksquare$
