---
name: Normality with an ultraconnected factor
kind: transfer
operator: product
clauses:
  - [~arg1.alexandrov, ~arg2.ultraconnected, ~arg1.normal, result.normal]
lean_proof: fun _ _ _ ↦ TopologyByExample.UltraconnectedProduct.normal
exchange: true
status: lean
lean: TopologyByExample.UltraconnectedProduct.normal
---
## Statement

Let $X$ be [Alexandrov](../properties/alexandrov.md) and
[normal](../properties/normal.md). If $Y$ is
[ultraconnected](../properties/ultraconnected.md), then
$X\times Y$ is normal.

The same holds with the two factors exchanged.

## Proof

The projection onto $X$ is closed. The projection of a closed set
is the union of its closed horizontal sections, and arbitrary unions
of closed sets are closed in an Alexandrov space.

Two disjoint closed sets have disjoint projections, since otherwise
some vertical line would contain two disjoint nonempty closed subsets.
Separate the projections by disjoint open sets and take their inverse
images.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
