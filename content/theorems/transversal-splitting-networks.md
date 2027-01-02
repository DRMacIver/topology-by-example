---
name: 'The partial transversal dichotomy from $cs^*$-networks below $\mathfrak b$ and $\mathfrak s$'
kind: general
concerns:
  properties: [partial-transversal-dichotomy, countable-k-network]
status: lean
lean: TopologyByExample.Alpha.Transversal.partial_of_small_network
---
## Statement

Let $\mathfrak b$ and $\mathfrak s$ be the
[bounding and splitting numbers](bounding-dominating-splitting-numbers.md).
Suppose that for each $x\in X$ and each countable $D\subseteq X$
containing $x$ there is a [$cs^*$-network at $x$ on $D$](transversal-network-full.md)
of size less than $\min\{\mathfrak b,\mathfrak s\}$.
Then $X$ satisfies the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

Fix $x$ and $D$, and let $\mathcal L$ be such a network. If $U$
is an open neighbourhood of $x$ and $A\subseteq D$ is infinite
and converges to $x$, some member of $\mathcal L$ lies in $U$
and meets $A$ infinitely. Thus $\mathcal L$
[tests every open neighbourhood](transversal-splitting-union.md).

Every neighbourhood contains an open neighbourhood. Hence if a set
$B\subseteq D$ has only finitely many points outside each tested
neighbourhood, it converges to $x$. The
[criterion using tests for convergence](transversal-splitting-tests.md)
now applies. $\blacksquare$

## Countable $cs^*$-networks

For a countable $cs^*$-network the
[thinning for all partial transversals](transversal-network-partial.md)
can be obtained by finite partitions. In fact, if each countable
subspace has countable $cs^*$-character, then
[both transversal dichotomies hold](transversal-network-tests.md).

For example, let $X$ be countable Hausdorff with a point $x$ such
that all other points are isolated. Suppose there are sets $E_{i,n}\subseteq X$ for
$i,n\in\mathbb N$ such that a subset $A$ converges to $x$ exactly when
for each $i$ there is $n$ with $A\setminus E_{i,n}$ finite.
This [countable array gives a countable $k$-network](transversal-countable-tests.md),
hence [countable $cs^*$-character](countable-k-network-cs-star.md).
Every subspace [inherits countable $cs^*$-character](transversal-network-inducing.md)
since the inclusion induces its topology. Thus both dichotomies hold.
$\blacksquare$
