---
name: Finite-dimensional aspherical semilocally simply connected pseudometrizable spaces have torsion-free fundamental groups
kind: implication
hypotheses: [semilocally-simply-connected, pseudometrizable, aspherical, finite-dimensional]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.QuotientImplications.torsionFreeFundamentalGroupSpace_of_finiteDimensional
---
## Statement

Every [pseudometrizable](../properties/pseudometrizable.md), [aspherical](../properties/aspherical.md), [finite-dimensional](../properties/finite-dimensional.md), [semilocally simply connected](../properties/semilocally-simply-connected.md) space has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is pseudometrizable, [the space $X_0$ is metrizable](kolmogorov-quotient-pseudometrizable.md). Like $X$, the quotient [is semilocally simply connected](kolmogorov-quotient-semilocally-simply-connected.md), [is aspherical](kolmogorov-quotient-aspherical.md) and [is finite-dimensional](kolmogorov-quotient-finite-dimensional.md).

Being metrizable, $X_0$ is T₀ and [proximal](pseudometrizable-implies-proximal.md), so [collectionwise normal](proximal-implies-collectionwise-normal.md) and therefore [collectionwise Hausdorff](collectionwise-normal-implies-collectionwise-hausdorff.md). It is also [countably paracompact](proximal-implies-countably-paracompact.md), hence [countably metacompact](countably-paracompact-implies-countably-metacompact.md). It has a [σ-locally finite base](metrizable-implies-sigma-locally-finite-base.md) and is therefore [meta-Lindelöf](sigma-locally-finite-base-implies-meta-lindelof.md). Hence [its fundamental groups are torsion-free](based-loops-collectionwise-hausdorff-meta-lindelof-torsion.md). Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-torsion-free-fundamental-group.md). $\blacksquare$
