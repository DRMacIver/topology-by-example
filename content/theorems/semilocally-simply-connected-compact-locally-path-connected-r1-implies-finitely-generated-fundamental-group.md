---
name: Compact locally path connected semilocally simply connected R₁ spaces have finitely generated fundamental groups
kind: implication
hypotheses: [semilocally-simply-connected, compact, locally-path-connected, r1]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.QuotientImplications.finitelyGeneratedFundamentalGroupSpace_of_compact
---
## Statement

Every [compact](../properties/compact.md), [locally path connected](../properties/locally-path-connected.md), [semilocally simply connected](../properties/semilocally-simply-connected.md) [R₁](../properties/r1.md) space has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [is semilocally simply connected](kolmogorov-quotient-semilocally-simply-connected.md), [is compact](kolmogorov-quotient-compact.md) and [is locally path connected](kolmogorov-quotient-locally-path-connected.md).

The Hausdorff space $X_0$ [has finitely generated fundamental groups](compact-hausdorff-locally-path-connected-semilocally-simple-fg-fundamental.md). Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-finitely-generated-fundamental-group.md). $\blacksquare$
