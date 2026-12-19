---
name: The countable chain condition in cozero complemented spaces with an isolated point
kind: implication
hypotheses: [cozero-complemented, has-isolated-point, connected, countable-chain-condition]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.CozeroIsolation.of_ccc
---
## Statement

A [connected](../properties/connected.md)
[cozero complemented](../properties/cozero-complemented.md) space
with [an isolated point](../properties/has-isolated-point.md)
and the [countable chain condition](../properties/countable-chain-condition.md)
is [basically disconnected](../properties/basically-disconnected.md).

## Proof

Let $x$ be an isolated point and $D$ the union of the cozero sets
missing $x$. The [closure of any countable subset of $D$](cozero-closure-isolated-point.md)
lies in $D$.

Take a maximal disjoint family of nonempty open sets each lying in a
cozero set missing $x$. This family is countable and has union dense
in $D$, since a nonempty open part of $D$ missing the union would
supply another member. Choose one such cozero superset per member.
Their union is cozero and misses $x$, so its closure lies in $D$ by
the same argument. Thus $D$ is closed. It is open and misses $x$,
so connectedness makes it empty.

Hence every continuous real-valued function is constant, since one
taking different values at $x$ and $y$ would put $y$ in $D$. Every
cozero set is therefore empty or the whole space, and has open closure. $\blacksquare$
