---
property: compact-open-homeo-group
value: true
status: lean
lean: TopologyByExample.Sheets.compactOpen
lean_proof: "TopologyByExample.Sheets.compactOpen A"
---
The closed points are precisely the points of $X$. Every sheet
point has its projection as its unique closed specialisation.
Hence a homeomorphism preserves $X$ and commutes with projection
to it. It permutes the sheets, which are the connected components
of the complement of $X$. The number of sheets projecting onto
$U$ determines $U\in\mathcal B$. Thus every member of the base
is preserved and every point of $X$ is fixed.

Prescribing the image sheet of a given sheet is an open condition
in the compact-open topology, by evaluation at any one of its
points. This prescription determines the map on that sheet,
since the projection is unchanged. Conversely, suppose $h(K)\subseteq V$
with $K$ compact and $V$ open. Remove $p^{-1}(V\cap X)$ from $K$.
Every homeomorphism sends the removed part into $V$. The compact
remainder meets only finitely many sheets, since these open sheets
cover it. Prescribing their images as under $h$ suffices. The
topology is therefore the topology of pointwise convergence on
the permutation group of the sheets, in which multiplication
and inversion are continuous. $\blacksquare$
