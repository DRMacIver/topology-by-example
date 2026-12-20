---
name: Countable tightness in cozero complemented spaces with an isolated point
kind: implication
hypotheses: [cozero-complemented, has-isolated-point, countable-tightness, connected]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.CozeroIsolation.of_countableTightness
---
## Statement

A [connected](../properties/connected.md)
[cozero complemented](../properties/cozero-complemented.md) space
with [an isolated point](../properties/has-isolated-point.md)
and [countable tightness](../properties/countable-tightness.md)
is [basically disconnected](../properties/basically-disconnected.md).

## Proof

Let $x$ be an isolated point and $D$ the union of the cozero sets
missing $x$. The [closure of any countable subset of $D$](cozero-closure-isolated-point.md)
lies in $D$.

By countable tightness, $D$ is closed. It is open and misses $x$,
so connectedness makes it empty.

Hence every continuous real-valued function is constant, since one
taking different values at $x$ and $y$ would put $y$ in $D$. Every
cozero set is therefore empty or the whole space, and has open closure. $\blacksquare$
