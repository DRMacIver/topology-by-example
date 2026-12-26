---
value: true
status: lean
lean: TopologyByExample.SignLimitTracks.dimAtMostOne
---
Use the indices of a finite open cover as colours. A colour is
available at a point if the corresponding cover member contains it.
Choose one available colour at each root and at each vertex $v_{a,p}$.
On track $a$ use the colour of $v_{a,p}$ at every vertex where it
is available. At each remaining vertex of this track choose any
available colour. The colour classes on the track are open, since
only the class containing $p$ needs to contain a neighbourhood of $p$.

Give each link the colours of its two endpoints. Both colours are
available there by openness of the original cover members. The sets
carrying each colour now give an open shrinking of the cover, with
each point in at most two sets. $\blacksquare$
