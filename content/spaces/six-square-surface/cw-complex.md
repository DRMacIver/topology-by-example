---
value: true
status: lean
lean: TopologyByExample.CWSurface.cw
lean_proof: TopologyByExample.CWSurface.cw false
---
Start with the four vertices in $\Theta_L$ and $\Theta_R$. Use their six
edges and the two intervals $\{P\}\times I,\{Q\}\times I$ in each cylinder
as the edges of a graph. The rest of the surface consists of the six open
squares. Each closed square attaches along four distinct edges of that
graph, with its four corners at distinct vertices. The quotient topology
is precisely the topology obtained by these successive attachments, since
both are final for the maps from the closed squares. The space is Hausdorff
because at each step only finitely many closed balls are attached to a
compact Hausdorff space along their boundaries, giving a closed equivalence
relation on the disjoint union.

Subdividing each edge at its midpoint and coning each subdivided square
boundary to its centre gives a triangulation. Its simplices correspond
to chains of incident cells in the square decomposition. $\blacksquare$
