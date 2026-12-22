---
value: true
status: lean
lean: TopologyByExample.CWFrame.positive_simple
---
*Realising products and maps.* An order-preserving map induces a
continuous map on realisations by adding the coordinates in each fibre.
For finite orders $U,V$ the projections give a homeomorphism
$$
|U\times V|\longrightarrow |U|\times|V|.
$$
Indeed, given a point in each factor, partition $[0,1]$ in two ways
into successive intervals whose lengths are its positive coordinates
in increasing order of the supporting chain. Give each pair of vertices
the length of intersection of their intervals. The pairs of positive
weight form a chain, and the projections have the given weights. This
choice is forced, since reading any chain of pairs in order gives both
partitions by grouping successive equal coordinates in each projection.
The continuous bijection is a homeomorphism by compactness.

If $r,s\colon U\to V$ are order-preserving and $r\le s$ pointwise,
their realisations are homotopic. Use $r$ at level $0$ and $s$ at level
$1$ of $U\times\{0<1\}$. This map is order-preserving and the
realisation of the second factor is an interval.

*The double cylinders.* The subcomplexes on $U\cup C$ and $V\cup C$
cover $|D(f,g)|$, since no chain meets both targets. They intersect
in $|C|$. The retraction of the first piece onto $|U|$ sends $C$ by
$f$ and fixes $U$. The underlying order map is pointwise below the
identity, so this is a deformation retraction by the preceding homotopy.
The second piece retracts in the same way using $g$. Thus van Kampen's
theorem for subcomplexes gives simple connectedness whenever the
targets have simply connected realisations and $|C|$ is path connected.

*The successive attachments.* Adding a layer of two incomparable
maximal points suspends the preceding complex, since it adds two cones
on it. Thus $|S|$ is a two-sphere and $|Y|$ is a double suspension
of five points. The first suspension is path connected, so its
suspension is simply connected by van Kampen applied to the two cones.
The double cylinder argument now gives simple connectedness of $|A|$
and then of $|Z|$. Since $|S\times S|$ is a product of two spheres,
the same argument applies at each of the four remaining steps.
$\blacksquare$
