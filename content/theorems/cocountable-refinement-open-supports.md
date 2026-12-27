---
name: 'Closures of open sets in cocountable refinements'
kind: general
concerns:
  operators: [cocountable-refinement]
  properties: [baire, t1, has-isolated-point]
status: lean
lean: TopologyByExample.CocountableRefinement.open_supports
---
## Statement

Let $X$ be a [Baire](../properties/baire.md) [$T_1$](../properties/t1.md)
space without [isolated points](../properties/has-isolated-point.md).
For each open set $W$ in the
[cocountable refinement](../operators/cocountable-refinement.md),
let $E(W)$ be the union of all open sets $U$ of $X$ such that
$U\setminus W$ is countable. Then $E(W)$ contains $W$, and the
closure of $W$ in the refinement is exactly the closure of $E(W)$
in $X$. Moreover, two refined open sets meet if and only if their
corresponding open sets $E(W)$ meet.

## Proof

Each point of $W$ belongs to a basic set $U\setminus C$ contained
in $W$. Then $U\setminus W\subseteq C$, so the point belongs to
$E(W)$. The closure of $E(W)$ in $X$ is also closed in the
refinement, giving one inclusion.

If $E(V)$ meets $E(W)$, take two original open sets witnessing this
at a common point. Their intersection is a nonempty open set, and
removing the two countable exceptional sets still leaves a point.
Indeed the complement of any countable set is dense, as it is the
intersection of countably many dense open complements of singletons.
This point belongs to $V\cap W$.

Now take $x$ in the original closure of $E(W)$. Every refined open
neighbourhood $V$ of $x$ has $E(V)$ meeting $E(W)$, so $V$ meets
$W$. Thus $x$ belongs to the refined closure of $W$. $\blacksquare$
