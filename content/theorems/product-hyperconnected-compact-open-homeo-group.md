---
name: Compact-open groups of products with a hyperconnected Noetherian factor
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~arg2.uniquely-homogeneous, ~arg2.admits-topological-group-structure, result.compact-open-homeo-group]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.HyperconnectedProduct.compactOpen
lean_proof: "fun _ _ _ _ _ _ _ _ ↦ TopologyByExample.HomeoGroups.HyperconnectedProduct.compactOpen"
---
## Statement

Let $X$ be a nonempty [hyperconnected](../properties/hyperconnected.md)
[Noetherian](../properties/noetherian.md) [T₁](../properties/t1.md) space.
Let $Y$ be a nonempty [connected](../properties/connected.md)
[Hausdorff](../properties/t2.md) space
[admitting a topological group structure](../properties/admits-topological-group-structure.md).
If both spaces are [uniquely homogeneous](../properties/uniquely-homogeneous.md),
then $X\times Y$ has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

The same holds with the two factors exchanged.

## Proof

Choose a compatible group law on $Y$ with identity $1$.
Every homeomorphism of the product
[acts separately on the two coordinates](product-hyperconnected-uniquely-homogeneous.md),
and every homeomorphism of $Y$ is a
[left translation](uniquely-homogeneous-admits-group-implies-compact-open-homeo-group.md).
Thus all product homeomorphisms have the form $(x,y)\mapsto(f(x),ay)$.

Recovering $f$ by restriction to $X\times\{1\}$ and projection is continuous
in the compact-open topology. Indeed, the condition $f[K]\subseteq U$
amounts to sending $K\times\{1\}$ into $U\times Y$. Evaluation of the
second coordinate at any fixed $(x,1)$ recovers $a$ continuously.

Conversely, the action of $\operatorname{Homeo}(X)\times Y$ on $X\times Y$
is continuous since
[$\operatorname{Homeo}(X)$ is discrete](noetherian-t1-uniquely-homogeneous-compact-open-homeo-group.md).
By the tube lemma this gives a continuous map from the product of the
groups into the compact-open homeomorphism group. Thus the compact-open
topology is the product topology, and both composition and inversion
are continuous.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
