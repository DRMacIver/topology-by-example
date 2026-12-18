---
name: The fundamental group is cyclic of order two
status: lean
lean: TopologyByExample.AntipodalSequences.fundamentalGroup
order: 3
---
## Statement

At each point of the [antipodal quotient](../index.md) the fundamental
group is isomorphic to $\mathbb Z/2\mathbb Z$.

## Proof

Choose a lift $x$ of the basepoint to the
[double covering](double-covering.md). A loop starting there lifts from
$x$ to either $x$ or $-x$. This sign depends only on the based homotopy
class by homotopy lifting, and concatenating loops multiplies their
signs because negation commutes with projection.

The [covering space contracts](../../punctured-real-power/contractible.md).
In particular it contains a path from $x$ to $-x$, whose projection
realises the negative sign. A loop with positive sign lifts to a loop
at $x$, which contracts fixing $x$ by simple connectedness. Projecting
this contraction shows that the sign homomorphism is injective. $\blacksquare$
