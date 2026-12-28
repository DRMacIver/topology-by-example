---
name: Small diagonals on ordinals
kind: implication
hypotheses: [ordinal-space, small-diagonal]
conclusion: countable
status: lean
lean: TopologyByExample.SmallDiagonal.countable_of_ordinal
---
## Statement

Every [ordinal space](../properties/ordinal-space.md) with a
[small diagonal](../properties/small-diagonal.md) is
[countable](../properties/countable.md).

## Proof

Every uncountable well order has an initial segment of order type
$\omega_1$, possibly the whole order. An initial segment carries its
order topology as a subspace, and
[a small diagonal passes to subspaces](small-diagonal-injections.md).
It therefore suffices to rule out a small diagonal on
[$\omega_1$](../spaces/omega-one/index.md).

Consider the pairs $(\alpha,\alpha+1)$ for $\alpha<\omega_1$. In any
uncountable subfamily the first coordinates are unbounded, so we can
choose a sequence of pairs with strictly increasing first coordinates
$\alpha_n$. Their supremum $\lambda$ is
[still countable](../spaces/omega-one/results/countable-sets-bounded.md).
Both coordinates converge to $\lambda$, since
$\alpha_n<\alpha_n+1\leq\alpha_{n+1}$. The closure of the subfamily
thus contains $(\lambda,\lambda)$. $\blacksquare$
