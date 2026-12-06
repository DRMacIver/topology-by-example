---
name: Zero-dimensional compact metrizable spaces are linearly orderable
kind: implication
hypotheses: [compact, t2, metrizable, zero-dimensional]
conclusion: linearly-orderable
status: lean
lean: TopologyByExample.CompactHausdorff.compact_t2_metrizable_zeroDimensional_linearlyOrderable
references:
  - source: engelking
    locator: Theorem 6.2.16
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md) [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [metrizable](../properties/metrizable.md) space is [linearly orderable](../properties/linearly-orderable.md).

## Proof

A compact metrizable space is second countable, so zero-dimensionality yields a countable sequence $(U_n)_{n \in \mathbb{N}}$ of clopen subsets separating points. The Cantor-ternary map $f : X \to \mathbb{R}$ defined by $f(x) = \sum_{n=0}^{\infty} 2 \cdot \mathbf{1}_{U_n}(x) / 3^{n+1}$ is continuous and injective. Pulling back the linear order of $\mathbb{R}$ along $f$ produces an order topology on $X$ that is Hausdorff and coarser than the original topology (every open ray $f^{-1}(-\infty, a)$ or $f^{-1}(a, \infty)$ is open in $X$). Since $X$ is compact in its original topology, the identity map to the order topology is a continuous bijection from a compact space onto a Hausdorff space, hence a homeomorphism. $\blacksquare$
