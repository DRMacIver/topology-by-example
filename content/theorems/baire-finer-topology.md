---
name: A finer topology whose nonempty open sets contain nonempty open sets of a Baire topology is Baire
kind: general
status: lean
lean: TopologyByExample.baireSpace_of_le
concerns:
  properties: [baire]
---
## Statement

Let $\sigma$ and $\tau$ be topologies on a set $X$ such that $\tau$ is finer than
$\sigma$ (every $\sigma$-open set is $\tau$-open), $(X, \sigma)$ is a
[Baire space](../properties/baire.md), and every nonempty $\tau$-open set
contains a nonempty $\sigma$-open set. Then $(X, \tau)$ is a Baire space.

## Proof

The identity map $(X, \tau) \to (X, \sigma)$ is continuous, since $\tau$ is finer
than $\sigma$, and surjective. The preimage of a $\sigma$-open set $V$ under it
is $V$, so by hypothesis every nonempty $\tau$-open set contains the preimage of
a nonempty $\sigma$-open set. By the theorem that
[a space mapping onto a Baire space so that nonempty open sets contain preimages of nonempty open sets is Baire](baire-continuous-surjection.md),
$(X, \tau)$ is a Baire space. $\blacksquare$
