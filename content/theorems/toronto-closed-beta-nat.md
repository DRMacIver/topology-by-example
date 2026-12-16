---
name: From a copy of βℕ to a closed copy in a Toronto space
kind: general
concerns: {properties: [toronto, contains-beta-nat, finite]}
status: lean
lean: TopologyByExample.TorontoBeta.closed_copy
---
## Statement

An infinite [Toronto space](../properties/toronto.md) that
[contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md)
also contains a closed copy.

## Proof

Such a space $X$ is [not scattered](contains-beta-nat-implies-not-scattered.md)
and therefore [has no isolated points](infinite-toronto-isolated-implies-scattered.md).
Let $K$ be the [Stone–Čech remainder](../spaces/stone-cech-remainder/index.md)
in the given copy. Its closure in $X$ misses the principal
ultrafilters of the copy, since $K$ is relatively closed there.
Hence $|\overline K|<|X|$ by the
[bound on proper closed subsets](toronto-small-closed.md).

Now $Y=K\cup(X\setminus\overline K)$ has the full cardinality
of $X$, and $K$ is closed in $Y$. The remainder contains a
[closed copy of $\beta\mathbb N$](../spaces/stone-cech-remainder/results/compactification-copy.md).
This copy is closed in $Y$ and transfers to $X$ by a homeomorphism. $\blacksquare$
