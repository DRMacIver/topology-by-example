---
name: Injectivity of the boundary maps on fundamental groups
order: 1
status: lean
lean: TopologyByExample.CWOctagon.attaching_incompressible
---
## Statement

For $b=0,1$ the map $a_b\colon F\to K_b$ induces an injection on
[fundamental groups](../../../glossary/fundamental-group.md)
at every basepoint.

## Proof

Fix $b$ and write $p_i=p_i^b$. We lift $a_b$ to a finite covering
of $K_b$ and construct a left inverse up to homotopy.

*The covering.* Use $60$ copies of the graph and its attached
cylinders, with sheet numbers $0,\ldots,59$. For each $i$ divide
the sheets into consecutive blocks of $p_i$ sheets. Write $j$
for the position in a block, starting at zero. For each block
take a single lifted core $i$ and attach the cylinder of sheet $j$
by the angular translation
$$
x\longmapsto x+q_i j/p_i.
$$
The projection forgets the sheet on the graph and on the open
cylinders, and multiplies angles by $p_i$ on the lifted cores.
The formulas agree on identifications.

There are separate copies of every neighbourhood away from the
cores. Over a sufficiently short arc on a core, each lifted arc
has one incident collar for every $j$ in its block. Translation
by $-q_i j/p_i$ takes it to the corresponding arc of that collar.
These are exactly the $p_i$ distinct arcs over the original arc
since $q_i=\pm1$. Thus the lifted arc and short incident collars
map homeomorphically to the original neighbourhood. This gives
a covering.

*The lift.* Send the two graphs of $F$ to sheets $0$ and $1$.
Follow the corresponding cylinders on the first and last thirds
of each annulus. They reach the same lifted core, at angles $x$
and $x+q_i/p_i$. Map the middle third there by $x+q_i u/p_i$.
This lifts $a_b$.

*The map back.* Send the graph of sheet $1$ to the second graph
in $F$ and all others to the first. Map each lifted core to the
circle at a fixed intermediate height of its annulus, preserving
the angle. In each attached cylinder interpolate the height
linearly from its graph to this circle and add $s q_i j/p_i$
to the angle at parameter $s$ from the graph. At the core this
is exactly the translation used for the attachment.

The composite on $F$ fixes both graphs. On each annulus it changes
the height by an endpoint-preserving parametrisation and adds a
real angular displacement vanishing at both ends. Interpolating
the height to the original height and the displacement to zero
gives a [homotopy](../../../glossary/homotopy-and-retract.md)
to the identity. Hence the lift induces injections on fundamental
groups. A loop whose projection contracts also contracts upstairs
by lifting the contraction, so $a_b$ induces injections as well.
$\blacksquare$
