---
name: "An asymmetric suspension is locally connected iff the space is"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: locally-connected
status: lean
lean: TopologyByExample.OrdinalSumLeft.locallyConnectedSpace_iff
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ is [locally connected](../properties/locally-connected.md) if and
only if $X$ is locally connected.

## Proof

*If $X$ is locally connected.* Points of the open subspace $X$ keep their connected open
neighbourhood bases. Each adjoined point $a$ has the least open neighbourhood
$U_a = X \cup \{b : a \le b\}$, in which every point specialises to $a$, making
$U_a$ contractible and hence connected.

*If $S_{\mathrm{asym}}(X)$ is locally connected.* Because $X$ is open in $S_{\mathrm{asym}}(X)$, $X$ inherits local
connectedness. $\blacksquare$
