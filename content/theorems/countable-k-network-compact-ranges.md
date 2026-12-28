---
name: Closed points detected by a countable $k$-network
kind: general
concerns: {properties: [countable-k-network, compact]}
status: lean
lean: TopologyByExample.CountableKNetwork.countable_compact_ranges
---
## Statement

In a space with a [countable $k$-network](../properties/countable-k-network.md),
only countably many closed points $x$ have the property that the range
of every sequence converging to $x$ is [compact](../properties/compact.md).

## Proof

In a nonempty space enumerate the $k$-network as $(N_i)$, allowing
repetitions. Each such point $x$ is uniquely determined by its
membership in finitely many initial $N_i$.

Indeed, otherwise choose $y_n\ne x$ agreeing with $x$ on the first
$n$ membership tests. The sequence $(y_n)$ converges to $x$, since
every open neighbourhood of $x$
[contains](countable-k-network-implies-countable-network.md)
some $N_i$ containing $x$. The range of $(y_n)$ is therefore compact.
It lies in the open set $X\setminus\{x\}$, so finitely many members
of the $k$-network missing $x$ cover the range. But all sufficiently
late $y_n$ miss all of those members, a contradiction.

There are only countably many finite membership patterns. $\blacksquare$
