---
name: 'Hereditary decomposability from local connectedness of subcontinua'
kind: general
concerns: {properties: [compact, connected, locally-connected, t2]}
status: lean
lean: TopologyByExample.hereditarilyDecomposableSpace_of_subcontinua
---
## Statement

Suppose that every compact connected subset of a Hausdorff space $X$
is locally connected. Then $X$ is hereditarily decomposable. Every
nondegenerate subcontinuum is the union of two proper subcontinua.

## Proof

Suppose some nondegenerate subcontinuum $K$ is indecomposable. Choose
two points and an open neighbourhood of the first whose closure misses
the second. By local connectedness a smaller connected neighbourhood
has closure $C$ contained in that first neighbourhood. This gives a proper
subcontinuum with nonempty interior in $K$.

The complement $K\setminus C$ must be connected. Indeed, in a separation
into two open sets each component of either set has closure meeting $C$
by boundary bumping. Adjoining each side in turn to $C$ would therefore
give two proper subcontinua covering $K$. Now $C$ and the closure of
$K\setminus C$ are themselves two proper subcontinua covering $K$, again
a contradiction. $\blacksquare$
