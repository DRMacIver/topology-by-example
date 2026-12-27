---
name: 'Every $T_{1/2}$ space is a $d$-space'
kind: implication
hypotheses: [t-half]
conclusion: d-space
status: lean
lean: TopologyByExample.THalfSpace.dSpace
---
## Statement

Every [$T_{1/2}$](../properties/t-half.md) space is a
[$d$-space](../properties/d-space.md).

## Proof

The space is $T_0$, since every singleton is open or closed.
Let $D$ be nonempty and directed in the specialisation order.
If $D$ contains an isolated point $x$, then the only point above $x$
is $x$ itself, so directedness makes $x$ the greatest element of $D$.
Otherwise each point of $D$ is closed, hence minimal in the order.
Two such points with a common upper bound in $D$ must coincide.
In either case $D$ has a greatest element, a least upper bound in its
closure. $\blacksquare$
