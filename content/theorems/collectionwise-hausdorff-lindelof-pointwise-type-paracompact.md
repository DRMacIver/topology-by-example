---
name: 'Paracompactness of Lindelöf collectionwise Hausdorff spaces of pointwise countable type via closed specialisations'
kind: general
concerns:
  properties: [collectionwise-hausdorff, lindelof, pointwise-countable-type, has-closed-point, paracompact]
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.paracompact_of_type
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[Lindelöf](../properties/lindelof.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md).
If every point specialises to a [closed point](../properties/has-closed-point.md),
then $X$ is [paracompact](../properties/paracompact.md).

## Proof

If $X$ is empty, the empty refinement suffices. Otherwise fix an open
cover. For each point take a compact set $K$ of countable
character containing it. The closure $\overline K$ is
[countably compact](collectionwise-hausdorff-countably-compact-closures.md)
and Lindelöf, hence compact. Choose a finite subfamily covering
$\overline K$. By [separating $K$ from the complement of its union](collectionwise-hausdorff-compact-outer-separation.md)
we obtain an open neighbourhood of $K$ whose closure is covered by
this finite subfamily.

Take a countable subcover and list its members as $W_n$, repeating
members if necessary. Let $\mathcal F_n$ be the finite subfamily
covering $\overline{W_n}$. At stage $n$
use the open sets
$$
U\setminus\bigcup_{i<n}\overline{W_i},\qquad U\in\mathcal F_n.
$$
Each point is covered at the first index for which it lies in
$\overline{W_n}$. Since $W_n$ misses all later stages, this open
refinement is locally finite. $\blacksquare$
