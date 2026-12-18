---
name: "An asymmetric suspension is second countable iff the space is"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: second-countable
status: lean
lean: TopologyByExample.OrdinalSumLeft.secondCountableTopology_iff
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ is [second countable](../properties/second-countable.md) if and only
if $X$ is second countable.

## Proof

*If $X$ is second countable.* Adjoining the three principal open sets
$X \cup \{b : a \le b\}$ to a countable base of $X$ yields a countable base of
$S_{\mathrm{asym}}(X)$.

*If $S_{\mathrm{asym}}(X)$ is second countable.* As a subspace of $S_{\mathrm{asym}}(X)$, $X$ is second countable.
$\blacksquare$
