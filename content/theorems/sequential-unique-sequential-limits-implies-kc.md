---
name: Sequential spaces with unique sequential limits are KC
kind: implication
hypotheses: [sequential, unique-sequential-limits]
conclusion: kc-space
status: lean
lean: TopologyByExample.kcSpace_of_sequentialSpace_uniqueSequentialLimitsSpace
---
## Statement

Every [sequential](../properties/sequential.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md) is [KC](../properties/kc-space.md).

## Proof

First, every countable compact subset $C$ is closed. Indeed, $C$ is
[sequentially compact](compact-countable-implies-sequentially-compact.md).
If a sequence in $C$ converges to $x$ in the ambient space, some subsequence
converges to a point of $C$. Uniqueness forces that point to be $x$.
Thus $C$ is sequentially closed and hence closed.

Now suppose a sequence in a compact set $K$ converges to $x$. The set $A$
of its terms together with $x$ is countable and compact, hence closed.
Consequently $K \cap A$ is compact. Being countable, it too is closed and
therefore contains $x$. Thus $K$ is sequentially closed and hence closed. $\blacksquare$
