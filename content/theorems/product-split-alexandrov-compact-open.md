---
name: Compact-open groups for products with a connected Alexandrov factor
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~arg1.compact-open-homeo-group, ~arg2.compact-open-homeo-group, result.compact-open-homeo-group]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.SplitProduct.alexandrov_compactOpen
lean_proof: "TopologyByExample.HomeoGroups.SplitProduct.alexandrov_compactOpen (X := X) (Y := Y)"
---
## Statement

Let $X$ and $Y$ be nonempty [connected](../properties/connected.md) spaces,
where $X$ is [T₀](../properties/t0.md) and [Alexandrov](../properties/alexandrov.md)
and $Y$ is [T₁](../properties/t1.md). If both factors have
[compact-open topological homeomorphism groups](../properties/compact-open-homeo-group.md),
then so does $X\times Y$.

The same holds with the two factors exchanged.

## Proof

For any locally compact $X$ and arbitrary $Y$, the map $(f,g)\mapsto f\times g$
is continuous in the compact-open topologies. Indeed, first
[extend $g$ by the identity](product-compact-open-homeo-group-second-factor.md).
Pair the resulting map with the constant map of value $f$. Pairing with
a variable constant is continuous. To see this, given a test on a compact
set, the tube lemma provides a product neighbourhood of $\{f\}$ times
the compact image of that set under the extended map. This yields
a neighbourhood of $f$ and a compact-open test on the extension.
Finally postcompose with
$$
(f,x,y)\longmapsto(f(x),y),
$$
which is continuous since $X$ is locally compact. In fact, given an open
neighbourhood of $f(x)$, choose a compact neighbourhood of $x$ carried
into it and use the corresponding compact-open test.

Here $X$ is locally compact since each point has a smallest open
neighbourhood, which is compact. Every product homeomorphism
[acts separately on the coordinates](product-split-alexandrov.md).
The inverse to $(f,g)\mapsto f\times g$ is continuous by restriction
to a fixed slice and projection in each coordinate. Hence the
compact-open topology gives exactly the product of the two topological
groups.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
