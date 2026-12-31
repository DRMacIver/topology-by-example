---
name: 'If $\mathfrak b>\aleph_1$, weakly separated separable nodec spaces of countable extent are σ-compact with countable networks and strong selection properties'
kind: general
concerns:
  properties: [separable, nodec, countable-extent, r1, pseudonormal, collectionwise-hausdorff, countable-network, sigma-compact, markov-rothberger, gamma-space]
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.profile
---
## Statement

Assume [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
Let $X$ be a [separable](../properties/separable.md)
[nodec](../properties/nodec.md) space of
[countable extent](../properties/countable-extent.md). If $X$ is
[$R_1$](../properties/r1.md),
[pseudonormal](../properties/pseudonormal.md) or
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
then $X$ has a [countable network](../properties/countable-network.md),
is [$\sigma$-compact](../properties/sigma-compact.md) and
[Markov Rothberger](../properties/markov-rothberger.md), and is a
[$\gamma$-space](../properties/gamma-space.md).

## Proof

In the [$R_1$ case](large-bounding-separable-r1-nodec-quotient.md)
the Kolmogorov quotient is countable. In either remaining case we
can separate any pair of distinct closed points, so again
[the quotient is countable](large-bounding-separable-nodec-closed-points.md).

Enumerate the indistinguishability classes. They are a countable
network, and each is compact since every open set meeting a class
covers it. For a Markov strategy in the Rothberger game, in inning
$n$ cover the $n$th class with a member of the current cover.
For the $\gamma$ selection from an $\omega$-cover, cover the first
$n$ classes by a single member at step $n$. A proper open set
misses some class and therefore appears only finitely often.
The selected family is infinite and covers each point cofinitely.
With only finitely many classes there is no $\omega$-cover, and a
Markov strategy can repeat a finite list of classes. The empty
case is immediate. $\blacksquare$
