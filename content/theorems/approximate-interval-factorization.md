---
name: Approximate factorization through fine interval maps
kind: general
status: lean
lean: TopologyByExample.ArcLike.exists_approximate_interval_factor
references:
  - {source: nadler-continuum-theory, locator: "12.17, pp. 241–243"}
---
## Statement

Let $X$ be a compact metric space, let $g:X\to I$ be continuous, and
let $\eta>0$. There is $\varepsilon>0$ such that every continuous
surjection $h:X\to I$ whose fibres have pairwise distances less than
$\varepsilon$ admits a continuous map $f:I\to I$ satisfying
$$|g(x)-f(h(x))|<\eta\qquad(x\in X).$$

## Proof

Uniform continuity of $g$ gives $\varepsilon>0$ such that
$d_X(x,y)<\varepsilon$ implies $|g(x)-g(y)|<\eta/2$.
For each $t\in I$, choose $a_t\in h^{-1}(t)$. The set
$$U_t=I\setminus h\bigl(\{x:|g(x)-g(a_t)|\ge\eta/2\}\bigr)$$
is open, since the set being mapped is compact. It contains $t$, by
the choice of $\varepsilon$ and the fibre condition on $h$.
Whenever $h(x)\in U_t$, one has $|g(x)-g(a_t)|<\eta/2$.

Choose a finite subcover $U_{t_1},\ldots,U_{t_m}$ and a continuous
partition of unity $\rho_1,\ldots,\rho_m$ subordinate to it. Thus
$\rho_j\ge0$, $\sum_j\rho_j=1$, and $\rho_j(s)\ne0$ implies
$s\in U_{t_j}$. Define
$$f(s)=\sum_{j=1}^m\rho_j(s)g(a_{t_j}).$$
This continuous convex combination takes its values in $I$. Its error at
$h(x)$ is at most $\eta/2$, by the triangle inequality and the support
condition on the partition. Since $\eta/2<\eta$, it has the required error.
$\blacksquare$
