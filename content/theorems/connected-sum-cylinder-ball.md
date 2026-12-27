---
name: A marked top cell in the joining cylinder
kind: general
concerns: {properties: [cw-complex, t2]}
status: lean
lean: TopologyByExample.CWConnectedSum.cylinder_ball
---
## Statement

Use the [cylinder construction](cw-connected-sum-decomposition.md)
with even dimension $n\ge2$. Allow both finite CW complexes
$A,B$ at the ends to have cells of dimension $n$ as well,
assuming each attaching sphere lands in the corresponding
$(n-1)$-skeleton and there is a common direction $p$ mapping
to a vertex at each end. Then the resulting space is a finite
CW complex. The cylinder supplies a characteristic ball for a
[blow-up](blow-up-side.md), with interior missing both ends,
a vertex on its boundary image, and the remaining cells giving
a finite decomposition of its exterior.

## Proof

Retain the cells on both ends and add the edge and $n$-cell
of the [cylinder decomposition](cw-connected-sum-decomposition.md).
The boundaries at the two ends of the new $n$-cell now lie in
lower-dimensional cells by the attaching hypothesis. All remaining
boundary points land on the edge or its endpoints.

No closed cell other than this $n$-cell meets its interior,
since boundaries land in strictly lower dimensions. Hence this
interior is open, having complement a finite union of compact
sets in a Hausdorff space. A corner of the parameter disk
$D^{n-1}\times[-1,1]$ gives direction $p$ at an endpoint,
so maps to a vertex. Identify the disk with the closed ball
in $\mathbb C^{n/2}$ by a radial change of norm.
$\blacksquare$
