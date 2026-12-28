---
name: Separable compressions and Gδ diagonals in Katětov extensions
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.separable-compression, result.gdelta-diagonal]
  - [~result.gdelta-diagonal, arg1.gdelta-diagonal]
status: lean
lean: TopologyByExample.KatetovExtension.gdeltaDiagonal_of_compression
lean_proof: >-
  ⟨TopologyByExample.KatetovExtension.gdeltaDiagonal_of_compression,
   TopologyByExample.KatetovExtension.reflect_gdeltaDiagonal⟩
---
## Statement

If $X$ has a [separable metrizable compression](../properties/separable-compression.md),
its [Katětov extension](../operators/katetov-extension.md) has a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md).
If the extension has a $G_\delta$ diagonal, so does $X$.

## Proof

Choose a compatible metric for the compression topology and replace
it by its minimum with $1$. Distances to the points of a countable
dense set distinguish points. They give a continuous injection from
$X$ into the Hilbert cube $[0,1]^{\mathbb N}$.

Since the cube is compact this map
[extends continuously](katetov-extension-compact-target.md) to the
Katětov extension. The extended map $g$ is injective on the
[open copy of $X$](katetov-extension-embedding.md). At each added
point $p$ use the open neighbourhood $X\cup\{p\}$, deleting the
at most one point of $X$ with image $g(p)$. This leaves an open set
since the extension is [Hausdorff](katetov-extension-t2.md).
The cube is metrizable and has a $G_\delta$ diagonal, so apply
[local injectivity](gdelta-diagonal-local-injections.md).

For the second assertion restrict the diagonal of the extension
to $X\times X$. $\blacksquare$
