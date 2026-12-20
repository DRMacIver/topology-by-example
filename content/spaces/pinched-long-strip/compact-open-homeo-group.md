---
value: true
status: lean
lean: TopologyByExample.PinchedStrip.compactOpenHomeoGroup
---
The [closed points](quasi-sober.md) are precisely the points of $K$.
Thus every homeomorphism preserves both pieces. Restriction to either
piece is continuous in the compact-open topology, since a compact
set of the piece is compact in $X$ and an open set of the piece is
the trace of an open set of $X$.

Conversely consider a test requiring the image of a compact set $C$
to lie in an open set $U$. Replacing $C$ by the intersection of all
open sets containing it leaves the test unchanged, since inverse images
of $U$ are open. This intersection is compact, since any finite open
cover of $C$ also covers it. Its [two traces are compact](coherent.md),
so the test splits into a compact-open test on each piece. Both groups
of restrictions sit inside the homeomorphism groups of
[compact Hausdorff spaces](compact.md), where
[composition and inversion are continuous](../../theorems/compact-t2-implies-compact-open-homeo-group.md).
It follows that both operations are continuous on the homeomorphism
group of $X$. $\blacksquare$
