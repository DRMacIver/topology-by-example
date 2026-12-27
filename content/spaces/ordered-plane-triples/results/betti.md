---
name: 'The first two positive Betti numbers'
status: lean
lean: TopologyByExample.OrderedPlaneTriples.betti
order: 30
---
## Statement

The first and second rational Betti numbers of $F_3(\mathbb C)$ are
$3$ and $2$ respectively.

## Proof

By the [product coordinates](coordinates.md) the space has the
homotopy type of $S^1\times P$. The twice-punctured plane $P$
[retracts by deformation](../../twice-punctured-plane/results/deformation.md)
onto a graph with one vertex and two loops. Taking the product with
the circle gives three edges and two faces, each attached by a
commutator. All cellular differentials vanish.
The two loops and the circle give three generators in degree one.
Crossing each loop with the circle gives the two in degree two. $\blacksquare$
