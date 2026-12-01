---
value: false
status: lean
lean: TopologyByExample.RadialPlane.not_countablyMetacompactSpace
---
Enumerate all nonempty rectangles with rational endpoints. Choose a point
in each successive rectangle, avoiding the first coordinates of previously
chosen points and all lines through two of them. This is possible: choose
a first coordinate outside a finite set, then a second coordinate outside
the finitely many heights of those lines. The resulting sequence $(p_n)$
is injective, Euclidean dense, and has no three collinear points.

Every subset of $\{p_n:n\in\mathbb N\}$ is closed in the radial plane,
since it meets each line in at most two points. Thus
$F_n=\{p_k:k\geq n\}$ is a decreasing sequence of closed sets with empty
intersection. Each $F_n$ remains Euclidean dense, being obtained from a
dense set by deleting finitely many points.

Horizontal and vertical lines are continuous in the radial plane, so
[the dense closed sequence obstruction](../../theorems/plane-dense-closed-sequence-not-countably-metacompact.md)
shows that it is not countably metacompact. $\blacksquare$
