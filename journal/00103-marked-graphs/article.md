Take a circle with two distinct points $0$ and $1$. Attach an interval
at each, ending in leaves $2$ and $3$ respectively. Choose two of the
four vertices as marks. Keep all open sets missing the marks. An open
set meeting a mark survives only if its complement in the whole graph
is countable.

Suppose the marks are $0$ and $2$, the ends of the same pendant edge.
A continuous map with no fixed points would have to interchange the
marks. Indeed, if a mark landed at an unmarked point, its fibre
would contain all but countably many points. The map is continuous
for the ordinary topology as well, so the fibre would be closed in
that topology. Only the whole graph is closed with countable complement.

Could a map interchanging the ends of the pendant edge move every
point of the edge? It has the whole graph to move through, and could
leave the edge and come back any number of times. Follow its image
and move a cut along the edge at the same time. The image starts
on the leaf side of the cut and finishes on the other side. The
sets of times spent on the two closed sides are closed and cover
the interval. At a time belonging to both, the moving image meets
the cut. That is a fixed point.

Now mark $0$ and $3$. Every homeomorphism still fixes a point. It must
preserve the marks and can distinguish a branch vertex from a leaf
in the ordinary topology. But a continuous map can exchange the
marks and move every point. Send the vertices $0,1,2,3$ respectively
to $3,0,3,0$. Map each of the two arcs of the circle onto a path from
$3$ to $1$ along the pendant edge, then from $1$ to $0$ along
the other arc. On each pendant edge go out and back along another
edge incident to the common image of its endpoints. This keeps
the fibres finite.

Finally mark $0$ and $1$. Exchange these vertices and exchange
the leaves. Interchanging the two arcs as well gives a homeomorphism
without a fixed point.

The three spaces have the same covering dimension and exactly the same
continuous maps into them from compact Hausdorff spaces. The moving
cut works on finite graphs without isolated vertices. When all vertices
are marked, it gives an exact criterion for extending any prescribed
vertex map without fixed points. On a nonempty graph this reduces the
fixed point property to a test of whether deleting all loops leaves
a tree.
