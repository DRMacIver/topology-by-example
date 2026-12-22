---
name: "An asymmetric suspension is Alexandrov iff the space is"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: alexandrov
status: lean
lean: TopologyByExample.OrdinalSumLeft.alexandrovDiscrete_iff
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ is [Alexandrov](../properties/alexandrov.md) if and only if $X$ is
Alexandrov.

## Proof

*If $X$ is Alexandrov.* An arbitrary intersection of open sets of $S_{\mathrm{asym}}(X)$ meets $X$ in an
open set of $X$, meets the adjoined poset in an upper set (as an intersection of upper
sets), and contains all of $X$ whenever it contains an adjoined point (since every member
does).

*If $S_{\mathrm{asym}}(X)$ is Alexandrov.* Because $X$ is an open subspace of $S_{\mathrm{asym}}(X)$, any intersection
of open sets of $X$ is open in $S_{\mathrm{asym}}(X)$ and hence in $X$. $\blacksquare$
