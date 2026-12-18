---
name: A map onto a real interval
order: 1
status: lean
lean: TopologyByExample.UltrafilterLevels.interval
---
## Statement

The [tower of free ultrafilters](../index.md) admits a continuous
real-valued map whose image contains $[0,5]$.

## Proof

Start with the identity on the bottom level, taking values in the usual
compact interval $[0,5]$. At each successive level send $p$ to the
limit along $p$ of the map on the preceding level. If a neighbourhood
of this limit is open, its preimage on the preceding level belongs
to $p$. This is precisely the condition for the full preimage to be
open. $\blacksquare$
