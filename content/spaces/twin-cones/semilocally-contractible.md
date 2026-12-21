---
value: false
status: lean
lean: TopologyByExample.TwinCone.not_semi
---
## Proof

Suppose the inclusion of a neighbourhood $U$ of $c=(b,b)$ contracts
in $X$. Write $H$ for the homotopy, starting at the inclusion.
In each cone the base contains points off its central segment
arbitrarily near $c$, since every neighbourhood of $o$ in $F$
contains points over nonzero positions.

Fix one of the coordinate projections to $K$. If the projected
track of $c$ avoids $v$ through time $s$, then so do the projected
tracks throughout some neighbourhood of $c$ in $U$, by compactness
of $[0,s]$. Thus at time $s$ the projection cannot be constantly $b$
on any neighbourhood of $c$. Otherwise a nearby point of the
corresponding base off the central segment would have reached that
segment without passing through the tip, contrary to the
[path obstruction](weakly-contractible.md).

If the track of $c$ never meets a tip, apply this at the final time
to a coordinate of the constant value equal to $b$. Otherwise take
the first time the track meets either tip, which exists by closedness.
The other coordinate has avoided its tip up to and including this
time. Yet it now equals $b$ throughout a neighbourhood of $c$, since
the coordinate at the tip is different from $b$ there. Both cases
give a contradiction. $\blacksquare$
