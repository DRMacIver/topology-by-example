---
name: Completely regular F-spaces have torsion-free fundamental groups
kind: implication
hypotheses: [completely-regular, f-space]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.QuotientImplications.torsionFreeFundamentalGroupSpace_of_completelyRegular_fSpace
---
## Statement

Every [completely regular](../properties/completely-regular.md) [F-space](../properties/f-space.md) has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. A completely regular space is [regular](completely-regular-implies-regular.md), hence [R₀](regular-implies-r0.md), so [the space $X_0$ is T₁](kolmogorov-quotient-r0.md). Like $X$, the quotient [is completely regular](kolmogorov-quotient-completely-regular.md) and [is an F-space](kolmogorov-quotient-f-space.md).

A completely regular T₀ space is [functionally Hausdorff](completely-regular-t0-implies-functionally-hausdorff.md), and a functionally Hausdorff F-space [is sequentially discrete](functionally-hausdorff-f-space-implies-sequentially-discrete.md). So $X_0$ is [totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md). A totally path disconnected space [has torsion-free fundamental groups](totally-path-disconnected-implies-torsion-free-fundamental-group.md), so $X_0$ does. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-torsion-free-fundamental-group.md). $\blacksquare$
