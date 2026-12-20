---
value: true
status: lean
lean: TopologyByExample.wedge_sierpinski_prod_compactOpen
lean_proof: TopologyByExample.wedge_sierpinski_prod_compactOpen unitInterval unitInterval
---
The square consists of exactly the closed points. Thus each homeomorphism
preserves the square and the extra interval separately.

Retract the space onto the square by moving the extra interval onto the
vertical segment at the point of attachment. Each point of the extra
interval specializes to its image. For a compact saturated set $K$, its
trace on the extra interval is exactly the inverse image there of its
projection to the square, by saturation and injectivity on the interval.
The projection is compact and therefore closed in the Hausdorff square.
Its inverse image is closed in the compact extra interval, so that trace
is compact. The trace on the square is compact by closedness.

In a compact-open test we may saturate the compact set without changing
the test. We can therefore split each test into two compact-open tests
on the invariant parts. Conversely, restriction to each part is continuous
since a compact subset of either part is compact in the whole space.
Both parts are compact Hausdorff, so composition and inversion are
continuous on each and hence on the whole space. $\blacksquare$
