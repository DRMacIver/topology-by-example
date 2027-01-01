---
name: 'Every space is clopen in a space failing both transversal dichotomies'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy]
  operators: [sum]
status: lean
lean: TopologyByExample.Alpha.clopen_transversal_extension
---
## Statement

Every space $Y$ embeds as a clopen subspace of a space $X$ in which both
the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
and the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
fail.

Suppose a property $P$ passes from a space to every space embedded in
it with clopen image. If $P$ holds in every space failing both
dichotomies, then $P$ holds in every space.

## Proof

Take the [Cantor cube](../spaces/cantor-cube-continuum/index.md)
$C=2^{\mathbb R}$. Its $\mathfrak c$ factors are all discrete spaces
of size two. Since the
[bounding number is at most $\mathfrak c$](bounding-dominating-splitting-numbers.md),
the [large product theorem](transversal-grid-product.md) rules out both
dichotomies on $C$.

Form the [disjoint sum](../operators/sum.md) $X=Y\sqcup C$.
Both summands are clopen. The [full](sum-full-transversal-dichotomy.md)
and [partial](sum-partial-transversal-dichotomy.md) dichotomies each
pass to summands, so either one on $X$ would give the same dichotomy
on $C$.

For the assertion about $P$, the hypothesis gives $P$ on $X$.
Restricting to the clopen copy of $Y$ gives $P$ on $Y$.
$\blacksquare$

In particular, no property inherited by clopen subspaces can follow
from failure of the full dichotomy unless it holds universally.
The same is true for the partial dichotomy, since the spaces used in
the proof fail both.

For a property $P$ invariant under homeomorphism, inheritance by clopen
subspaces is equivalent to the rule $P(A\sqcup B)\Rightarrow P(A)$
for all $A,B$. Indeed, every clopen subset $U$ of a space $Z$ gives a
decomposition $Z\cong U\sqcup(Z\setminus U)$, since both pieces are
open. Conversely $A$ is clopen in $A\sqcup B$. The
[example with four summands](transversal-simultaneous-failures.md)
uses this observation for several properties at once.
