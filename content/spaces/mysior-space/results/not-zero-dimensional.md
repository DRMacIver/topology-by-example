---
name: Not zero-dimensional
status: lean
lean: TopologyByExample.Mysior.not_zeroDimensionalSpace
order: 5
---
## Statement

The open and closed subsets of $X$ do not form a base of its topology.

## Proof

The set $K = \{(x, 0) : x \le 0\}$ is closed and does not contain $\infty$ (see the
proof that the space is [not completely regular](../completely-regular.md)). If
the open and closed sets formed a base, some open and closed $U$ would satisfy
$\infty \in U \subseteq X \setminus K$. But
[such a $U$ contains all but countably many points of the base line](clopen-sets-containing-infinity.md),
while it misses the uncountably many points of $K$. $\blacksquare$
