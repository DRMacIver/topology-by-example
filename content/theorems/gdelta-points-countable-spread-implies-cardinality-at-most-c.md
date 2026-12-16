---
name: Countable spread and $G_\delta$ points bound cardinality
kind: implication
hypotheses: [gdelta-points, countable-spread]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.PiBounds.spread
cross_ids:
  pi-base: [T000741]
---
## Statement

Every space with [$G_\delta$ points](../properties/gdelta-points.md)
and [countable spread](../properties/countable-spread.md) has
[cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Assume the space is nonempty. For each $x$ choose open sets $U_n(x)$ with intersection $\{x\}$.
For distinct $x,y$ choose a pair $c(x,y)=(n,m)$ with $y\notin U_n(x)$
and $x\notin U_m(y)$. Assign any pair to $c(x,x)$.

Construct a nonempty set $D$ of size at most $\mathfrak c$ as follows.
At each countable stage, for each countable subset $A$ of the points
already chosen and each pattern $(c(a,y))_{a\in A}$ realized by a point
$y$ outside $A$, add one such witness outside $A$. Take unions at limits.
The bound follows from $\mathfrak c^{\aleph_0}=\mathfrak c$. After
$\omega_1$ stages every countable subset of $D$ has been treated.

If $y\notin D$, choose distinct $x_\alpha\in D$ for $\alpha<\omega_1$
so that $c(x_\beta,x_\alpha)=c(x_\beta,y)$ whenever $\beta<\alpha$.
This is possible by the witness property. On an uncountable set of
indices the pair $c(x_\beta,y)$ is constant, say $(n,m)$. For those
indices $U_n(x_\beta)\cap U_m(x_\beta)$ misses every other chosen
point in that set, contradicting countable spread. $\blacksquare$
