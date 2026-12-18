---
name: "An asymmetric suspension is acyclic iff the space is"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: acyclic
status: lean
lean: TopologyByExample.DecoratedSuspension.acyclicSpace_iff
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ is [acyclic](../properties/acyclic.md) if and only if $X$ is acyclic.

## Proof

Because $S_{\mathrm{asym}}(X)$ is homotopy equivalent to the
[two-pole extension](../operators/two-pole-extension.md) $S(X)$, $S_{\mathrm{asym}}(X)$ is acyclic if
and only if $S(X)$ is acyclic, which holds if and only if $X$ is
[acyclic](two-pole-extension-acyclic.md). $\blacksquare$
