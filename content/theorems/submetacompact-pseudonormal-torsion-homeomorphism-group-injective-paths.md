---
name: Injective paths in submetacompact pseudonormal spaces with a torsion homeomorphism group
kind: implication
hypotheses: [submetacompact, pseudonormal, torsion-homeomorphism-group, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.SmallClassRetraction.submeta_torsion_paths
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) space with
[a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md).
Suppose $X$ is [submetacompact](../properties/submetacompact.md).
If $X$ is [connected](../properties/connected.md) and
[locally injectively path connected](../properties/locally-injectively-path-connected.md),
then it is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

An infinite class of indistinguishable points would contain distinct
points $x_n$ indexed by $n\in\mathbb Z$. Sending $x_n$ to $x_{n+1}$
and fixing every other point would
preserve every open set and give a homeomorphism of infinite order.
Hence each class is finite.

Each point has [compact closure](t0-submetacompact-nonempty-implies-has-closed-point.md).
In a refining cover of finite order at the point, only finitely many
members meet its closure. This step uses no separation axiom.

The [path splicing criterion](pseudonormal-countable-classes-injective-paths.md)
now applies. Minimal nonempty closed subsets of the point closures are
countable, so pseudonormality provides the required separations. $\blacksquare$
