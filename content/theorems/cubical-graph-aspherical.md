---
name: Asphericity of cubical quotients associated to graphs
kind: general
concerns:
  properties: [aspherical, cw-complex]
status: lean
lean: TopologyByExample.CubeManifold.base_aspherical
---
## Statement

For a finite graph $\Gamma$ and a sign group $G$ satisfying the
[clique condition](cubical-graph-cw.md), the cubical quotient
$Z_\Gamma/G$ is [aspherical](../properties/aspherical.md).

## Proof

Induct on the number of vertices to prove asphericity of $Z_\Gamma$.
The empty graph on no vertices gives a point. For a vertex $v$ cover
the space by $x_v<1$ and $x_v>-1$. On the first set move $x_v$
linearly to $-1$, and on the second move it to $1$. Thus both
sets retract by deformation onto copies of the cubical space with
$v$ deleted. Dropping the coordinate $v$ on the whole space
restricts to a homotopy equivalence on each side, so both sides
inject on fundamental groups.

On their intersection the coordinates at non-neighbours of $v$
other than $v$ are fixed signs within each component. Each component
is the product of $(-1,1)$ with the cubical space of the graph
induced by the neighbours. Indeed, cubical spaces of this form are
path connected. Each point can be joined to a vertex in its
closed face, and all edges of the ambient cube are present.
The intersection components are therefore aspherical by induction.
Projection onto the neighbour coordinates restricts to a homotopy
equivalence on each component and extends over both open sets.
Consequently each inclusion is injective on fundamental groups.

Small boxes about a point, meeting only closed cubes containing that
point, are star-shaped about it. Thus $Z_\Gamma$ is locally path connected
and satisfies the local path condition of the
[aspherical union theorem](aspherical-union.md), which gives asphericity
of $Z_\Gamma$.

Finally $G$ acts freely and is finite. The covering
$Z_\Gamma\to Z_\Gamma/G$ induces isomorphisms on all homotopy groups
in degrees at least two. $\blacksquare$
