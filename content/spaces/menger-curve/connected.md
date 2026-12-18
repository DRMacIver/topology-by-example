---
value: true
status: lean
lean: instance
---
All twelve edges of $Q$ survive every subdivision, since the three
subcubes along any edge are retained. Their union is connected.

We show by induction that each $M_n$ is connected. The cube $M_0$ is
connected. If $M_n$ is connected, so is each copy $f_d(M_n)$. This copy
contains all the corners of $f_d(Q)$, at least one of which lies on an
edge of $Q$. Thus the copies all meet the connected union of edges of $Q$
contained in $M_{n+1}$, so $M_{n+1}$ is connected.

The sets $M_n$ are decreasing and compact. If $M$ were disconnected,
the two disjoint compact sets in a separation would have disjoint open
neighbourhoods. By compactness some $M_n$ would be contained in their
union. It would meet both, contradicting connectedness. $\blacksquare$
