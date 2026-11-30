---
name: A product is not normal when a map's graph cannot be separated from a horizontal line
kind: general
status: lean
lean: TopologyByExample.not_normalSpace_prod_of_forall_exists_tendsto
concerns:
  properties: [normal]
  operators: [product]
---
## Statement

Let $X$ and $Y$ be spaces with $Y$ Hausdorff, let $e : X \to Y$ be continuous, and
let $y \in Y$ be a point with $e(x) \ne y$ for every $x \in X$. Suppose that for
every family $(N_x)_{x \in X}$ of neighbourhoods of $y$ there are a sequence
$(u_n)$ in $X$ converging to a point $z \in X$ such that $e(u_{n+1}) \in N_{u_n}$
for every $n$. Then $X \times Y$ is not [normal](../properties/normal.md).

## Proof

The graph $G = \{(x, e(x)) : x \in X\}$ is closed: if $e(x) \ne w$, disjoint open
sets $O \ni e(x)$ and $O' \ni w$ give the open set $e^{-1}(O) \times O'$ around
$(x, w)$, which misses $G$. The line $H = X \times \{y\}$ is closed, since
$\{y\}$ is closed in the Hausdorff space $Y$. They are disjoint, since $e$ never
takes the value $y$.

Suppose that $X \times Y$ is normal, and let $U \supseteq G$ and $V \supseteq H$
be disjoint open sets. For $x \in X$, the set $N_x = \{w : (x, w) \in V\}$ is a
neighbourhood of $y$, since $V$ is open and contains $(x, y)$. Take $(u_n)$ and $z$
as in the hypothesis. Then $(u_n, e(u_{n+1})) \in V$ for every $n$. On the other
hand $u_n \to z$ and $u_{n+1} \to z$, so by continuity of $e$,
$(u_n, e(u_{n+1})) \to (z, e(z))$, a point of $G \subseteq U$. So
$(u_n, e(u_{n+1})) \in U$ for some $n$, contradicting $U \cap V = \emptyset$.
$\blacksquare$
