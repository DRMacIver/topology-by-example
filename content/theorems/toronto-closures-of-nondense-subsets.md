---
name: Closures of nondense subsets of a fixed set in a Toronto space
kind: general
concerns: {properties: [toronto, has-isolated-point]}
status: lean
lean: TopologyByExample.TorontoTraces.small_attracted
---
## Statement

Let $X$ be a [Toronto space](../properties/toronto.md) without
[isolated points](../properties/has-isolated-point.md), of infinite
regular cardinality $\kappa$. Let $A\subseteq X$ have cardinality $\mu$
with $2^\mu<2^\kappa$. Then
$$
\left|\bigcup_{\substack{B\subseteq A\\\overline B\ne X}}
\bigl(\overline B\setminus A\bigr)\right|<\kappa.
$$

## Proof

Each [proper closed subset](toronto-small-closed.md) of $X$ has
cardinality less than $\kappa$. Regularity means a union of fewer
than $\kappa$ sets of cardinality less than $\kappa$ still has
cardinality less than $\kappa$. This proves the assertion when
$2^\mu<\kappa$.

Suppose $\kappa\le 2^\mu$. Then $\mu$ is infinite and
$$
\kappa^\mu\le (2^\mu)^\mu=2^\mu<2^\kappa.
$$
Since $\mu<\kappa$, there are fewer than $\kappa$ distinct
[closure labels](toronto-closure-labels-function-bound.md) over $A$.
For each point in the union, some proper $\overline B$ contains that
point and hence every point with the same label. Each such class
therefore has cardinality less than $\kappa$. Apply regularity to
the union of these classes. $\blacksquare$
