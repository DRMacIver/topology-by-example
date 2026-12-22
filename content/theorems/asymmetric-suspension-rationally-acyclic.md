---
name: "An asymmetric suspension is rationally acyclic iff the space is"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: rationally-acyclic
status: lean
lean: TopologyByExample.DecoratedSuspension.rationallyAcyclicSpace_iff
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ is [rationally acyclic](../properties/rationally-acyclic.md) if and
only if $X$ is rationally acyclic.

## Proof

Because $S_{\mathrm{asym}}(X)$ is homotopy equivalent to the
[two-pole extension](../operators/two-pole-extension.md) $S(X)$, $S_{\mathrm{asym}}(X)$ is rationally
acyclic if and only if $S(X)$ is rationally acyclic, which holds if and only if $X$ is
[rationally acyclic](two-pole-extension-rationally-acyclic.md). $\blacksquare$
