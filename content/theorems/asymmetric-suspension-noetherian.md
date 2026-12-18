---
name: "An asymmetric suspension is Noetherian iff the space is"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: noetherian
status: lean
lean: TopologyByExample.OrdinalSumLeft.noetherianSpace_iff
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ is [Noetherian](../properties/noetherian.md) if and only if $X$ is
Noetherian.

## Proof

A space is Noetherian if and only if every subset is compact.

*If $X$ is Noetherian.* Every subset of $S_{\mathrm{asym}}(X)$ is the union of its intersection with $X$
(compact in $X$, hence in $S_{\mathrm{asym}}(X)$) and a finite subset of the three adjoined points.

*If $S_{\mathrm{asym}}(X)$ is Noetherian.* Every subset of $X$ is compact in $S_{\mathrm{asym}}(X)$, hence compact in
the subspace $X$. $\blacksquare$
