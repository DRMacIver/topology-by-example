---
name: 'Complete developments give avoidance'
order: 30
when: [regular]
status: lean
lean: TopologyByExample.EscapingTraces.Data.avoids_of_complete
---
## Statement

If $X$ has a [complete development](../../../theorems/escaping-trace-ultrafilter.md),
then [avoidance](avoidance.md) holds.

## Proof

For a complete development $(\mathcal G_n)$ use regularity
to choose $W_n(x)$ about each $x$ with closure inside a member
of $\mathcal G_n$. If an escaping $p_i$ contained some $W_n(x)$
at every level, it would [converge](../../../theorems/escaping-trace-ultrafilter.md),
a contradiction. $\blacksquare$
