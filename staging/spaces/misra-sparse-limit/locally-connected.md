---
value: false
status: lean
lean: TopologyByExample.MisraSparse.EnumeratedLimit.not_locallyConnectedSpace
---
## Proof

Extend the entire initial stage by apex tails to obtain an open subset $O$ of the limit. Fix an initial point $x$. Every open neighbourhood $C$ of $j_0(x)$ contained in $O$ meets a genuinely new point $y$ at stage one. Indeed its initial trace meets a cell in a designated copy; the successor attachment at that cell forces the neighbourhood to meet fresh cells.

At stage one a clopen set separates $y$ from the image of $x$. Intersect that clopen set and its complement with the trace of $O$, and extend both pieces by apex tails. Their extensions are disjoint and open, and their union is $O$: tail extension preserves binary unions and can be restarted at a later trace. The neighbourhood $C$ meets both extensions, so it is not preconnected. Consequently $j_0(x)$ has no connected open neighbourhood inside $O$. $\blacksquare$
