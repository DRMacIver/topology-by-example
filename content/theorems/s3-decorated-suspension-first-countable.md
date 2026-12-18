---
name: "An $S_3$-decorated suspension is first countable iff the space is"
kind: transfer
operator: s3-decorated-suspension
rule: iff-all
property: first-countable
status: lean
lean: TopologyByExample.OrdinalSumLeft.firstCountableTopology_iff
---
## Statement

The $S_3$-decorated suspension [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) $S_{S_3}(X)$ is [first countable](../properties/first-countable.md) if and only if
$X$ is first countable.

## Proof

*If $X$ is first countable.* Each point of the open subspace $X$ retains a countable
neighbourhood base, and each adjoined point $a$ has the least open neighbourhood
$X \cup \{b : a \le b\}$.

*If $S_{S_3}(X)$ is first countable.* As a subspace of $S_{S_3}(X)$, $X$ is first countable.
$\blacksquare$
