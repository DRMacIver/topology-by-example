---
name: '$\Sigma$-product of the lexicographically ordered Hilbert cube over $\mathbb{R}$'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SigmaLexHilbertCube.Space
  module: TopologyByExample.Spaces.FrontierSpaces5
forms:
  subject: 'the $\Sigma$-product of the lexicographically ordered Hilbert cube over $\mathbb{R}$'
---
## Definition

Let $K = [0, 1]^{\mathbb{N}}$ be the [lexicographically ordered Hilbert cube](../lexicographic-hilbert-cube/index.md), with least point $0_K$. For any function $f \in K^{\mathbb{R}}$, its *support* is $\operatorname{supp}(f) = \{r \in \mathbb{R} : f(r) \ne 0_K\}$. The **$\Sigma$-product of the lexicographically ordered Hilbert cube over $\mathbb{R}$** is the subspace
$$
X = \{f \in K^{\mathbb{R}} : \operatorname{supp}(f) \text{ is countable}\}
$$
equipped with the subspace topology inherited from the product space $K^{\mathbb{R}}$. Write $0_X \in X$ for the constant function with value $0_K$.

## Description

This space is [Tychonoff](tychonoff-space.md), [connected](connected.md), [totally path disconnected](totally-path-disconnected.md), [sequentially compact](sequentially-compact.md) (and hence [pseudocompact](pseudocompact.md)), and [Fréchet–Urysohn](frechet-urysohn.md) (and hence [sequential](sequential.md)), but has [no countable $\pi$-character](countable-pi-character.md).
