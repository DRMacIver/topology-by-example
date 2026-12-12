---
value: true
status: lean
lean: TopologyByExample.OpcRationalsSquare.countableKNetwork
---
Write $X = \mathbb{Q}^*$ and define $f \colon X \to \mathbb{R}$ by $f(q)=\arctan q$ for rational $q$ and $f(\infty)=\pi/2$. We use the map $g=f \times f$ into the plane.

Suppose $f(x_n)$ converges to $r$. A rational cluster point $q$ of $(x_n)$ forces $r=f(q)$, since $f$ is continuous at $q$. Conversely, if $r=f(q)$, then eventually $x_n$ is rational and the rational tail converges to $q$ by continuity of the tangent at $r$. That tail together with $q$ is compact in $\mathbb{Q}$, so its complement in $X$ is a neighbourhood of $\infty$ missing the tail. Thus $\infty$ cannot be a cluster point. It follows that any two sequences whose images converge to the same real number must have identical cluster points if each has at least one.

For disjoint compact subsets $K,L$ of the square, the closures of $g(K)$ and $g(L)$ are disjoint. Otherwise take sequences in $K$ and $L$ whose images converge to the same point of the plane. By compactness each has a cluster point in its respective set. Applying the preceding observation in each coordinate shows that the two cluster points coincide, a contradiction.

Take the inverse images under $g$ of a countable base for the plane. If $K \subseteq U$ with $K$ compact and $U$ open, put $L=X^2 \setminus U$, compact since the square is compact. The closure of $g(K)$ is compact since $g$ is bounded. Finitely many base members disjoint from the closure of $g(L)$ therefore cover the closure of $g(K)$. Their inverse images cover $K$ inside $U$. $\blacksquare$
