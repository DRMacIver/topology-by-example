---
name: A contractible factor raising dimension while preserving rigidity
kind: general
concerns: {properties: [finite, t0, rigid, dim-at-most-one, contractible]}
status: lean
lean: TopologyByExample.ArtinianSpace.rigid_high_factor
---
## Statement

Let $S$ and $M$ be finite [rigid](../properties/rigid.md)
T₀ spaces, with $S$ nonempty. If the dimension of $M$ is greater than one, there is
a finite contractible T₀ space $C$ such that $S\times C$ is rigid
and has dimension greater than one.

## Proof

Put a chain of $|S|+2$ points before $M$ in the
[ordinal sum](artinian-ordinal-sum-properties.md), with open sets
ordered downwards. The resulting $C$ is rigid since the chain and
$M$ are rigid. Its least point is generic, so $C$ is contractible.
The closed copy of $M$ forces the dimension of $C$ to exceed one,
and the [same holds for the product](product-dim-at-most-one-reflects.md).
The [initial chain](product-initial-chain-actions.md) forces
homeomorphisms of $S\times C$ to permute the vertical lines.
Rigidity of the two factors now makes every homeomorphism the
identity. $\blacksquare$
