---
name: 'From failure of the partial dichotomy on a product to failure on a square'
kind: general
concerns:
  properties: [countable, t2, frechet-urysohn, almost-discrete, full-transversal-dichotomy, partial-transversal-dichotomy]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.exists_square_of_failure
---
## Statement

Let $X$ and $Y$ be countable Hausdorff
[Fréchet–Urysohn](../properties/frechet-urysohn.md)
[almost discrete](../properties/almost-discrete.md) spaces.
Suppose each satisfies the [unrestricted full dichotomy](transversal-overlap.md)
and the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md),
and $X\times Y$ fails the partial transversal dichotomy.

Then there is a countable Hausdorff Fréchet–Urysohn almost discrete
space $Z$ satisfying both of these dichotomies such that $Z\times Z$
fails the partial transversal dichotomy.

## Proof

Let $x$ and $y$ be the unique nonisolated points of $X$ and $Y$.
Put
$$
 Z=(X\times\{y\})\cup(\{x\}\times Y)
$$
with the subspace topology from $X\times Y$. The two axes are
embedded copies of $X$ and $Y$ meeting at $z=(x,y)$.

*The topology at the intersection.* The space $Z$ is countable
and Hausdorff. The point $z$ is nonisolated even on the first axis.
If $a\ne x$, the open set $\{a\}\times Y$ cuts out just $(a,y)$
in $Z$. For $b\ne y$, the open set $X\times\{b\}$ cuts out $(x,b)$.
Thus $Z$ is almost discrete.

If $z\in\overline S$ for $S\subseteq Z$, split $S$ into its traces
on the two axes. Closure preserves finite unions, so $z$ belongs to
the closure of at least one trace. It then belongs to the closure
of that trace in its axis. The Fréchet–Urysohn property of the axis
gives a sequence from $S$ converging to $z$ there and hence in $Z$.
At isolated points constant sequences suffice.

*The two dichotomies.* The unrestricted full dichotomy
[holds on the product](transversal-product-overlap.md) of the two
nonempty spaces and [passes to subspaces](transversal-overlap-inducing.md).
For the partial dichotomy at $z$, use the
[criterion for two covering injections](transversal-partial-covering-injections.md).
The two axis embeddings cover $Z$, take $x$ and $y$ to $z$, and
preserve and reflect convergence of sets at those points. Thus the
partial dichotomy holds at $z$. No infinite set converges to any
other point, since each is isolated.

*The square.* The map $(a,b)\mapsto((a,y),(x,b))$ embeds
$X\times Y$ in $Z\times Z$ as the product of the two axes. The
partial dichotomy on the square would
[pass to this subspace](subspace-partial-transversal.md), contrary
to hypothesis. $\blacksquare$
