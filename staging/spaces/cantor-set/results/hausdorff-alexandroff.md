---
name: Every compact metrizable space is a continuous image
status: lean
lean: TopologyByExample.CantorSet.exists_continuous_surjective_of_compactSpace
order: 4
---
## Statement

Every nonempty compact metrizable space $X$ is a continuous image of $C$: there is
a continuous surjection $C \to X$.

## Proof

Let $Q = I^{\mathbb{N}}$ be the [Hilbert cube](../../hilbert-cube/index.md). The
space $X$ is compact, hence
[σ-compact](../../../theorems/compact-implies-sigma-compact.md) and so
[Lindelöf](../../../theorems/sigma-compact-implies-lindelof.md), and metrizable, hence
[separable](../../../theorems/lindelof-metrizable-implies-separable.md); so
[$X$ embeds in $Q$](../../hilbert-cube/results/separable-metrizable-embeds.md).
Let $e : X \to Q$ be an embedding. Its image $e(X)$ is compact, hence closed in
the Hausdorff space $Q$, and nonempty.

There is a [continuous surjection $g : C \to Q$](../../hilbert-cube/results/image-of-cantor-set.md).
The set $F = g^{-1}(e(X))$ is closed in $C$ and nonempty, since $g$ is onto. By
the [retraction theorem for closed subsets of $C$](closed-subsets-are-retracts.md)
there is a continuous map $r : C \to C$ with image $F$. Then $g \circ r$ is a
continuous map of $C$ onto $e(X)$, and $e^{-1} \circ g \circ r$ is a continuous
map of $C$ onto $X$, since $e$ is a homeomorphism onto its image. $\blacksquare$

This is the Hausdorff–Alexandroff theorem.
