---
name: Closed cozero sets in locally connected F-spaces
kind: general
concerns:
  properties: [locally-connected, f-space]
status: lean
lean: TopologyByExample.FSpace.closed_of_locallyConnected
---
## Statement

Every cozero set of a [locally connected](../properties/locally-connected.md)
[F-space](../properties/f-space.md) is closed.

## Proof

Write the cozero set as $\{f>0\}$ with $f$ continuous and nonnegative.
Suppose $x$ belongs to its closure and $f(x)=0$. The image under $f$
of each connected open neighbourhood of $x$ contains zero and a positive
number, hence an interval $[0,a]$ with $a>0$. Take any strictly
decreasing positive sequence tending to zero. The two disjoint open
sets of [alternating intervals](pseudoradial-f-space-closed-cozeros.md)
both meet every such interval $[0,a]$. Since connected open
neighbourhoods form a local base, the closures of their two disjoint
cozero inverse images both contain $x$, a contradiction. $\blacksquare$
