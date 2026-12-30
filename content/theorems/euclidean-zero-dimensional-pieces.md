---
name: A cover of Euclidean n-space by n+1 zero-dimensional subspaces
kind: general
concerns: {properties: [embeddable-in-euclidean-space, zero-dimensional, countable-dimensional, finite-dimensional]}
status: lean
lean: TopologyByExample.ChartDimension.euclidean_pieces
references:
- {source: engelking-dimension-1978, locator: "Examples 1.5.9, p. 44", note: "a different decomposition of Euclidean n-space, by the number of rational coordinates"}
---
## Statement

Every subspace of $\mathbb R^n$ is a union of $n+1$
[zero-dimensional](../properties/zero-dimensional.md) subspaces.

## Proof

Choose pairwise disjoint dense sets $D_0,\ldots,D_n$ in $\mathbb R$,
for instance distinct cosets of $\mathbb Q$.
For $0\le i\le n$ take
$$
S_i=X\cap(\mathbb R\setminus D_i)^n.
$$
Each coordinate of a point can belong to at most one $D_i$.
With only $n$ coordinates, every point therefore belongs to some
$S_i$.

Intervals with endpoints in $D_i$ give a clopen basis on
$\mathbb R\setminus D_i$. Products of these intervals give clopen
bases on the corresponding powers, and restricting to $S_i$
preserves this property. $\blacksquare$
