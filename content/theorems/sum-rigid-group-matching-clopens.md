---
name: The group of a sum of two rigid spaces as matching clopen sets
kind: general
concerns: {properties: [rigid, abelian-homeomorphism-group, torsion-homeomorphism-group], operators: [sum]}
status: lean
lean: TopologyByExample.IndependentProjection.rigid_sum_supports
---
## Statement

Let $X$ and $Y$ be [rigid](../properties/rigid.md). Consider the
family of all clopen sets $U\subseteq X$ that are homeomorphic to
a clopen subspace of $Y$. The map
$$
h\longmapsto C(h)=\{x\in X:h(x)\in Y\}
$$
identifies the homeomorphism group of the [sum](../operators/sum.md)
$X\sqcup Y$ with this family under symmetric difference.

## Proof

For every $h$, the clopen set $C(h)$ is carried homeomorphically onto
$h(X)\cap Y$, which is clopen in $Y$. Conversely, given any such $U$ and
a homeomorphism onto a clopen subset of $Y$, interchange the two sets by
that map and its inverse and fix everything else. This realises $U$ as
$C(h)$.

The sum has [commuting homeomorphisms](sum-rigid-abelian.md). Every
orbit meeting both summands is therefore [a pair](abelian-clopen-orbit-pair.md).
On such an orbit the composite of two homeomorphisms exchanges the
points precisely when exactly one factor does. Points of $X$ whose
orbits stay in $X$ never belong to $C(h)$. This gives
$C(fg)=C(f)\mathbin{\triangle} C(g)$.

Finally, if $C(h)$ is empty then $h(X)\subseteq X$. Since
[$h^2$ is the identity](sum-rigid-involutions.md), equality holds.
The homeomorphism preserves both summands and hence is the identity
by rigidity. The kernel is trivial, proving the identification.
$\blacksquare$
