---
name: Path connectedness in cozero complemented spaces with an isolated point
kind: implication
hypotheses: [cozero-complemented, has-isolated-point, path-connected]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.CozeroIsolation.of_paths
---
## Statement

A [path connected](../properties/path-connected.md)
[cozero complemented](../properties/cozero-complemented.md) space
with [an isolated point](../properties/has-isolated-point.md)
is [basically disconnected](../properties/basically-disconnected.md).

## Proof

Let $x$ be an isolated point and $D$ the union of the cozero sets
missing $x$. The [closure of any countable subset of $D$](cozero-closure-isolated-point.md)
lies in $D$.

In particular $D$ is sequentially closed. Its preimage under any
path is open and sequentially closed, hence clopen in the unit
interval. For a path starting at $x$ the preimage is therefore empty.
Every point is reachable by such a path, so $D$ is empty.

Hence every continuous real-valued function is constant, since one
taking different values at $x$ and $y$ would put $y$ in $D$. Every
cozero set is therefore empty or the whole space, and has open closure. $\blacksquare$
