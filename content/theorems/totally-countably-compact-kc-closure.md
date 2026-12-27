---
name: 'Compact subsequence closures in KC spaces'
kind: general
concerns:
  properties: [totally-countably-compact, kc-space]
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.iff_compactClosure
---
## Statement

A [KC space](../properties/kc-space.md) is [totally countably compact](../properties/totally-countably-compact.md)
if and only if every sequence has a subsequence whose range has compact closure.

## Proof

Given a subsequence contained in a compact set $K$, the closure of its
range lies in $K$ since $K$ is closed. This closure is compact as a closed
subset of $K$. Conversely a compact closure itself supplies the required
compact set. $\blacksquare$
