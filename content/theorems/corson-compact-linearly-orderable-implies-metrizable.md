---
name: Linearly orderable Corson compacta are metrizable
kind: implication
hypotheses: [corson-compact, linearly-orderable]
conclusion: metrizable
status: lean
lean: TopologyByExample.CompactHausdorff.corsonCompact_linearlyOrderable_metrizable
---
## Statement

Every [Corson compact](../properties/corson-compact.md) [linearly orderable](../properties/linearly-orderable.md) space is [metrizable](../properties/metrizable.md).

## Proof

Fix a linear order inducing the topology of $X$ and a Corson embedding $e : X \hookrightarrow \Sigma(\mathbb{R}^\Gamma)$. Insert an open unit interval $(0, 1)$ into every adjacent jump $(a, b)$ of $X$ to form a connected compact linearly ordered space $\widetilde{X}$ containing $X$ as a closed subspace. Extending $e$ by linear interpolation along each jump together with one auxiliary bump coordinate $\min(t, 1 - t)$ supported only on that jump embeds $\widetilde{X}$ into a $\Sigma$-product of real lines. Hence $\widetilde{X}$ is a connected linearly orderable Corson compactum, which is separable and therefore metrizable; consequently its subspace $X$ is metrizable. $\blacksquare$
