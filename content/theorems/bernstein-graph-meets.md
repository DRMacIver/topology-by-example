---
name: A partial Bernstein graph and its horizontal sections
kind: general
status: lean
lean: TopologyByExample.BernsteinGraph.meets
concerns:
  properties: [second-countable, t0]
---
## Statement

Let $Y$ be a nonempty [second countable](../properties/second-countable.md)
[T₀](../properties/t0.md) space. Enumerate all pairs $(C,y)$ of an
uncountable closed set $C\subseteq\mathbb R$ and a point $y\in Y$ as
$(C_\alpha,y_\alpha)_{\alpha<\mathfrak c}$, using the initial ordinal
of the continuum. For each $\alpha$, choose two distinct points
$a_\alpha,b_\alpha\in C_\alpha$ avoiding every earlier $a_\beta,b_\beta$.
Form the partial graph
$$
G=\{(a_\alpha,y_\alpha):\alpha<\mathfrak c\}\subseteq\mathbb R\times Y.
$$

For every $y\in Y$, the horizontal section
$G_y=\{x\in\mathbb R:(x,y)\in G\}$ meets every uncountable closed subset
of $\mathbb R$.

## Proof

There are at most $\mathfrak c$ closed subsets of the line, since every
open subset is a union of members of a countable base. The closed rays
$[r,\infty)$ for $r\in\mathbb R$ give $\mathfrak c$ distinct uncountable
closed sets. As $Y$ is nonempty and has
[at most $\mathfrak c$ points](second-countable-t0-implies-cardinality-at-most-c.md),
the required enumeration exists.

Each $C_\alpha$ has cardinality $\mathfrak c$. Indeed, removing the union of
all basic open intervals meeting it in a countable set leaves an uncountable
closed subset with no isolated points. This subset
[contains a copy of Cantor space](perfect-complete-metric-cantor-injection.md).
Fewer than $\mathfrak c$ points have been used at any stage, so both choices
are possible. When the pair $(C,y)$ occurs, the chosen point $a_\alpha$
belongs to $C\cap G_y$. $\blacksquare$
