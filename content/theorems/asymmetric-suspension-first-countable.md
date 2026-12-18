---
name: "An asymmetric suspension is first countable iff the space is"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: first-countable
status: lean
lean: TopologyByExample.OrdinalSumLeft.firstCountableTopology_iff
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ is [first countable](../properties/first-countable.md) if and only if
$X$ is first countable.

## Proof

*If $X$ is first countable.* Each point of the open subspace $X$ retains a countable
neighbourhood base, and each adjoined point $a$ has the least open neighbourhood
$X \cup \{b : a \le b\}$.

*If $S_{\mathrm{asym}}(X)$ is first countable.* As a subspace of $S_{\mathrm{asym}}(X)$, $X$ is first countable.
$\blacksquare$
