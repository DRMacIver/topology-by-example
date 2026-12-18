---
name: "An $S_3$-decorated suspension is second countable iff the space is"
kind: transfer
operator: s3-decorated-suspension
rule: iff-all
property: second-countable
status: lean
lean: TopologyByExample.OrdinalSumLeft.secondCountableTopology_iff
---
## Statement

The $S_3$-decorated suspension [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) $S_{S_3}(X)$ is [second countable](../properties/second-countable.md) if and only
if $X$ is second countable.

## Proof

*If $X$ is second countable.* Adjoining the five principal open sets
$X \cup \{b : a \le b\}$ to a countable base of $X$ yields a countable base of
$S_{S_3}(X)$.

*If $S_{S_3}(X)$ is second countable.* As a subspace of $S_{S_3}(X)$, $X$ is second countable.
$\blacksquare$
