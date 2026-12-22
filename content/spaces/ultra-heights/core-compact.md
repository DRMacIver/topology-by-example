---
value: true
status: lean
lean: TopologyByExample.UltraHeights.core
---
The ambient product is locally compact. In the lower-ray interval,
the sets $(0,b]$ with $0<b<1$ are compact since any open set containing
$b$ contains the entire set, and they give a neighbourhood base at
each point by varying $b$ above it.

Suppose the trace of an ambient open set $U$ on our space lies in
the trace of another ambient open set $V$. At each $(x,t)\in U$
there is a surviving point $(x,s)\in U$ with $s>t$, since at most
one height was removed over $x$. Thus $(x,s)\in V$, which forces
$(x,t)\in V$ by the lower-ray topology. Apply the
[open trace criterion](../../theorems/core-compact-open-traces.md),
using [core compactness of the ambient space](../../theorems/locally-compact-implies-core-compact.md).
$\blacksquare$
