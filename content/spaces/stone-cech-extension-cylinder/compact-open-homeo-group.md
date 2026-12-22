---
value: true
status: lean
lean: TopologyByExample.HomeoGroups.ProductAction.stoneCechNaturals_interval
---
Write $C$ for the closed extension and $I$ for the interval. Since any
two nonempty opens of $C$ intersect, each continuous map from $C$ to $I$
is constant. Applying this to the second coordinates of a homeomorphism
and its inverse shows that they permute the slices $C\times\{t\}$.

On each slice the new point is fixed in the $C$ coordinate, being the
unique point common to all nonempty opens. Every other point traces a
continuous path in $\beta\mathbb N$ as $t$ varies. These paths are constant
by total disconnectedness. Thus the action splits into a homeomorphism
of $C$ and one of $I$.

The compact-open topology is the product topology on these actions.
Restriction to a slice and projection are continuous. Conversely, to
keep the image of a compact set $K$ in an open set, cover $K$ by
finitely many open rectangles mapped into target rectangles, shrinking
the interval sides so their closures still map into the prescribed sides.
Require the interval map to satisfy these finitely many compact tests.
For each subset of the rectangles, take the points of $K$ whose second
coordinate misses all the other interval sides. This is compact. Require
its first projection to map into the union of the selected first target
sides. Choosing the subset whose interval sides contain the second
coordinate of a given point verifies the test there.

Both factors have topological homeomorphism groups, by compact
Hausdorffness of the original spaces and preservation under closed
extension. Hence the two operations are continuous on the product. $\blacksquare$
