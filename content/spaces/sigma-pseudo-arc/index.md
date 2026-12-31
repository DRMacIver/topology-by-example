---
name: '$\Sigma$-power of the pseudo-arc over $\mathbb{R}$'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SigmaPseudoArc.Space
  module: TopologyByExample.Spaces.FrontierSpaces5
forms:
  subject: 'the $\Sigma$-power of the pseudo-arc over $\mathbb{R}$'
---
## Definition

Let $P$ be the [pseudo-arc](../pseudo-arc/index.md), and fix a basepoint $e \in P$. For any function $x \in P^{\mathbb{R}}$, its *support* is $\operatorname{supp}(x) = \{r \in \mathbb{R} : x(r) \ne e\}$. The **$\Sigma$-power of the pseudo-arc over $\mathbb{R}$** is the subspace
$$
\Sigma(\mathbb{R}, P) = \{x \in P^{\mathbb{R}} : \operatorname{supp}(x) \text{ is countable}\}
$$
equipped with the subspace topology inherited from the product space $P^{\mathbb{R}}$. Write $e_{\mathrm{const}} \in \Sigma(\mathbb{R}, P)$ for the constant function with value $e$.

## Description

This space is [Hausdorff](t2.md), [normal](normal.md), [connected](connected.md), [ω-bounded](omega-bounded.md), and [totally path disconnected](totally-path-disconnected.md), but is [not locally compact](locally-compact.md).
