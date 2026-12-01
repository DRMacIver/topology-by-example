---
name: The Fréchet weighted metric induces the countable product topology
kind: general
status: lean
lean: TopologyByExample.FrechetProductMetric.metric_spec
references:
  - {source: steen-seebach-2e, locator: 'Example 134, item 7, p. 152'}
---
## Statement

Let $(X,d)$ be a metric space with a uniform finite bound on its distances.
On $X^{\mathbb N}$, the formula
$$D(x,y)=\sum_{n=0}^{\infty}2^{-(n+1)}d(x_n,y_n)$$
defines a metric inducing the product topology. Consequently, the identity
map is a homeomorphism between this metric space and the topological product.

## Proof

Choose a nonnegative bound $B$ for the distances. Each summand is nonnegative
and at most $B2^{-(n+1)}$, so the series converges uniformly. Symmetry follows
term by term, and summing the coordinate triangle inequalities gives the
triangle inequality for $D$. If $D(x,y)=0$, every summand vanishes. Since
all weights are positive, $x_n=y_n$ for every $n$.

For fixed $x$, the summands are continuous functions of $y$ in the product
topology. Uniform convergence makes $D(x,\cdot)$ continuous, so every
$D$-ball is product-open. Conversely, consider a basic product neighbourhood
of $x$, restricting finitely many coordinates $n\in F$. Choose positive
$r_n$ whose coordinate balls lie in those restrictions. If $F$ is nonempty,
choose $\varepsilon>0$ no greater than each $2^{-(n+1)}r_n$; for an empty
$F$, any positive $\varepsilon$ works. Whenever $D(x,y)<\varepsilon$, the
inequality
$$2^{-(n+1)}d(x_n,y_n)\leq D(x,y)$$
places $y$ in each required coordinate ball. Thus every basic product
neighbourhood contains a $D$-ball, proving equality of the topologies.
$\blacksquare$
