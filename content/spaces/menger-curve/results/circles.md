---
name: Circles in every open set
status: lean
lean: TopologyByExample.MengerCurve.circles
---
## Statement

Every nonempty open subset of the Menger curve contains a subspace
homeomorphic to a circle.

## Proof

The boundary of the bottom face of $Q$ is a circle in $M$ by the
[segment construction](segments.md). By
[self-similarity](self-similar.md), every point belongs to a scaled copy
of $M$ of diameter at most $3^{-n}$ for every $n$. Given a nonempty
open set, choose a point in it and a copy through that point small enough
to lie in the set. The copy contains its own bottom square boundary.
$\blacksquare$
