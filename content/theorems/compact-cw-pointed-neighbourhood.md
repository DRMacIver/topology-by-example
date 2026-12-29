---
name: Contracting an open neighbourhood to its centre in a compact CW-complex
kind: general
concerns: {properties: [compact, cw-complex, locally-contractible, contractible]}
status: lean
lean: TopologyByExample.CWComplexes.exists_pointedContraction
---
## Statement

Every point $x$ of a [compact](../properties/compact.md)
[CW-complex](../properties/cw-complex.md) has an open neighbourhood
$U$ that contracts in itself to $x$ by a homotopy fixing $x$ throughout.
The point may lie in a cell of any dimension.

## Proof

A compact CW-complex has finitely many cells. Induct on successive
attachments of closed disks, starting with the empty space. A point
of the new open cell has a Euclidean neighbourhood and hence a
contraction by straight lines. Attaching a zero-cell leaves the old
space open.

Suppose a disk of positive dimension has been attached to $A$ and
$x\in A$. Delete the centre of the new cell. In the resulting open
space deform the punctured disk radially onto its boundary, keeping
$A$ fixed. On a radius the deformation takes $ru$ to
$((1-t)r+t)u$ for $0<r\le 1$. It fixes the boundary pointwise and
so respects all the identifications given by the attaching map.
Write $p$ for the final retraction onto $A$.

By induction take an open neighbourhood $V$ of $x$ in $A$ contracting
in itself to $x$ with $x$ fixed. The set $U=p^{-1}(V)$ is open in
the whole space. Each point has constant image under $p$ along
its radial path, so the deformation carries $U$ into itself.
Following it by the contraction of $V$ gives the desired contraction.
$\blacksquare$
