---
name: 'Pseudonormality when closed countably compact subsets are compact'
kind: general
concerns:
  properties: [countably-paracompact, collectionwise-hausdorff, t0, pointwise-countable-type, countably-compact, compact, pseudonormal]
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.pseudo_type_closed
---
## Statement

Let $X$ be a [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md).
If every closed [countably compact](../properties/countably-compact.md)
subset is [compact](../properties/compact.md), then $X$ is
[pseudonormal](../properties/pseudonormal.md).

## Proof

Every open set meeting $\overline{\{x\}}$ contains $x$. Countable
paracompactness gives a point-finite open refinement of any countable
open cover, and only the finitely many members containing $x$ meet
$\overline{\{x\}}$. Thus singleton closures are countably compact
and hence compact. Each contains a minimal nonempty closed subset
by compactness and Zorn's lemma. This is a singleton by $T_0$.

Thus each point has a closed specialisation. In particular
[closures of compact sets are countably compact](collectionwise-hausdorff-countably-compact-closures.md)
and therefore compact. Apply the
[pseudonormality criterion](countably-paracompact-collectionwise-pointwise-type-pseudonormal-test.md). $\blacksquare$
