---
name: Two zero-dimensional pieces from a locally countable family of fibres
kind: general
concerns: {properties: [regular, t1, countable-dimensional, zero-dimensional, embeddable-in-real-line]}
status: lean
lean: TopologyByExample.ChartDimension.LocallyCountable.pieces
---
## Statement

Let $X$ be a [regular](../properties/regular.md)
[$T_1$](../properties/t1.md) space with a continuous map $p:X\to J$
to a $T_1$ space. Suppose each fibre
[embeds in the line](../properties/embeddable-in-real-line.md) and
each point has a neighbourhood meeting only countably many fibres.
Then $X$ is a union of two [zero-dimensional](../properties/zero-dimensional.md)
subspaces.

## Proof

Choose a real coordinate on each fibre giving an embedding there.
Split $X$ into points with rational and irrational coordinate.
Each piece meets each fibre in a second-countable zero-dimensional
space, using intervals with endpoints in the opposite set.

Work in one piece. Inside any prescribed open neighbourhood of a
point choose a closed neighbourhood $N$ meeting only countably
many fibres. Its fibre slices are closed since $J$ is $T_1$. They
are Lindelöf with clopen bases, so they have covering dimension
at most zero. Indeed a countable clopen refinement of a finite cover
can be disjointified by subtracting the earlier members.

The space $N$ is regular and Lindelöf, hence normal.
By the [countable closed sum theorem](covering-dimension-countable-closed-sum.md)
it has covering dimension at most zero. Use
[ultranormality](ultranormal-iff-covering-dimension-zero.md)
to find a clopen neighbourhood in $N$ contained in its interior.
This neighbourhood is clopen in the whole piece. $\blacksquare$
