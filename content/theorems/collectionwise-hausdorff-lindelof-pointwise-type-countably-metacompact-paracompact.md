---
name: 'Paracompactness of Lindelöf countably metacompact collectionwise Hausdorff $T_0$ spaces of pointwise countable type'
kind: implication
hypotheses: [collectionwise-hausdorff, lindelof, t0, countably-metacompact, pointwise-countable-type]
conclusion: paracompact
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.paracompact_type_meta
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[countably metacompact](../properties/countably-metacompact.md)
[Lindelöf](../properties/lindelof.md) [$T_0$](../properties/t0.md) space
of [pointwise countable type](../properties/pointwise-countable-type.md)
is [paracompact](../properties/paracompact.md).

## Proof

Each singleton closure $C=\overline{\{x\}}$ is countably compact. Indeed,
add $X\setminus C$ to a countable cover of $C$ by open subsets of $X$ and
take a point-finite open refinement. Its members meeting $C$ all contain
$x$, so there are only finitely many of them. As a closed subspace $C$
is also Lindelöf, hence compact. A minimal nonempty closed
subset exists by compactness and Zorn's lemma and is a singleton
by $T_0$. Thus every point specialises to a closed point, as required
by the [paracompactness
criterion](collectionwise-hausdorff-lindelof-pointwise-type-paracompact.md).
$\blacksquare$
