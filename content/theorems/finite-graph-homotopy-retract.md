---
name: A finite connected graph in a compact Hausdorff curve is a homotopy retract
kind: general
concerns: {properties: [cw-complex, compact, connected, t2, dim-at-most-one]}
status: lean
lean: TopologyByExample.GraphRecognition.graph_homotopy_retract
---
## Statement

Let $G$ be a nonempty connected [compact CW-complex](cw-compact-dim1-implies-finitely-many-orbits.md)
of [covering dimension at most one](../properties/dim-at-most-one.md).
If $K$ is compact Hausdorff of dimension at most one and $i:G\to K$
is a continuous injection, there is a continuous $r:K\to G$ such that
$r\circ i$ is homotopic to the identity of $G$.

## Proof

The space $G$ is a finite connected graph. Contracting the edges of
a spanning tree gives a homotopy equivalence $b:G\to B$ with a
[finite bouquet of circles](cw-compact-connected-dim1-implies-aspherical.md).
Choose a homotopy inverse $c:B\to G$.

By compactness, $i$ embeds $G$ as a closed subspace of $K$. Since $K$
is normal, the [bouquet extension theorem](finite-bouquet-extension.md)
extends the map $i(x)\mapsto b(x)$ to a continuous $g:K\to B$.
Then $r=c\circ g$ satisfies $r\circ i=c\circ b\simeq\mathrm{id}_G$.
$\blacksquare$
