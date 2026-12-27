---
name: 'Finite $T_{1/2}$ spaces are aspherical'
kind: implication
hypotheses: [finite, t-half]
conclusion: aspherical
status: lean
lean: TopologyByExample.THalfSpace.aspherical
---
## Statement

Every [finite](../properties/finite.md)
[$T_{1/2}$](../properties/t-half.md) space is
[aspherical](../properties/aspherical.md).

## Proof

Order $X$ by $x\le y$ if $x\in\overline{\{y\}}$.
The singleton condition implies that every point is minimal or
maximal and that this relation is antisymmetric.
The order complex, whose simplices are the nonempty finite chains,
is therefore a graph.

By the finite space comparison theorem, the realisation of this
complex has the same homotopy groups as $X$. Here the comparison
map fixes each vertex and sends the interior of each edge to its
larger endpoint. The principal upper sets form a basis and are
contractible. The inverse image of each is a tree with some
outer endpoints omitted. Indeed, a maximal point gives its open star.
For a minimal point, one has its full star together with the open
edges incident to the adjacent maximal vertices. These contract
to the full star, which contracts to the original vertex.

Each connected component of a graph has a tree as its universal
cover. Trees are contractible, so all higher homotopy groups vanish. $\blacksquare$
