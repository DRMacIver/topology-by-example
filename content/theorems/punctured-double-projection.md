---
name: The projection of a punctured double on locally connected domains
kind: general
status: lean
lean: TopologyByExample.PuncturedDouble.continuous_coord_comp
---
## Statement

Let $X$ be a compact first countable Hausdorff space and $p\in X$.
Take two disjoint copies $i(X)$ and $j(X)$ of the underlying set.
In the **punctured double** $D_pX$ a set $U$ is open precisely when

- $i^{-1}(U)$ is open in $X$,
- if $j(x)\in U$ then $i^{-1}(U)$ contains a punctured neighbourhood
  of $x$, and
- if $i(p)\in U$ then $U$ contains all but finitely many points of $j(X)$.

These conditions are preserved by arbitrary unions and finite
intersections. Complements of singletons satisfy them, so $D_pX$ is $T_1$.

Write $r(i(x))=r(j(x))=x$. If $A$ is first countable and locally
connected and $f\colon A\to D_pX$ is continuous, then $rf$ is continuous.

## Proof

Away from $i(p)$ the projection is continuous. Indeed, for an open
neighbourhood $V$ of $x\ne p$, the set $i(V\setminus\{p\})$ is open.
Adding $j(x)$ gives an open neighbourhood of $j(x)$ over $V$, and
the latter construction works also for $x=p$.

Suppose $f(a)=i(p)$. Fix a closed neighbourhood $W$ of $p$. There
is a neighbourhood of $a$ on which every value of $f$ in the first
copy belongs to $i(W)$. Otherwise first countability gives $a_n\to a$
with $f(a_n)=i(x_n)$ and $x_n\notin W$. By compactness and first
countability we can pass to a subsequence with $x_n\to x$ for some
$x\notin\operatorname{int}W$. Let $K=\{x\}\cup\{x_n:n\in\mathbb N\}$.
This set is closed and each point of $K\setminus\{x\}$ is isolated
in $K$. Consequently
$$
i(X\setminus K)\cup j(X\setminus\{x\})
$$
is an open neighbourhood of $i(p)$ missing every $f(a_n)$, a contradiction.

Choose a connected neighbourhood $B$ of $a$ on which this restriction
holds. If $f(B)$ contains $j(y)$ for some $y\notin W$, then
$i(X\setminus W)\cup\{j(y)\}$ isolates $j(y)$ in $f(B)$. That singleton
is closed as well, contradicting connectedness since $i(p)\in f(B)$.
Thus $rf(B)\subseteq W$. Closed neighbourhoods form a base at $p$
by regularity, proving continuity. $\blacksquare$
