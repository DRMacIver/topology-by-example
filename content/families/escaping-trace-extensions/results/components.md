---
name: 'Components of the original points'
order: 42
status: lean
lean: TopologyByExample.EscapingTraces.Data.components
---
## Statement

At $x\in X$ the connected component in $Y$ is the image of its
connected component in $X$. The same holds for path components.

## Proof

*From $X$ to $Y$.* Connected and path connected sets remain so
under the [embedding](embedding.md).

*From $Y$ to $X$.* No connected subset containing $x$ can contain
a point outside $X$, by the [singleton components](extra-components.md)
of all those points. Such a subset therefore lies in the original
subspace. Its connectedness, or path connectedness, is unchanged
on restricting the ambient space to $X$. $\blacksquare$
