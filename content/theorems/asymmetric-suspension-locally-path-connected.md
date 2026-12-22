---
name: "An asymmetric suspension is locally path connected iff the space is"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: locally-path-connected
status: lean
lean: TopologyByExample.OrdinalSumLeft.locallyPathConnectedSpace_iff
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ is [locally path connected](../properties/locally-path-connected.md)
if and only if $X$ is locally path connected.

## Proof

*If $X$ is locally path connected.* Points of the open subspace $X$ keep their path
connected neighbourhood bases. Each adjoined point $a$ has the least open neighbourhood
$U_a = X \cup \{b : a \le b\}$, in which every point specialises to $a$, making
$U_a$ contractible and hence path connected.

*If $S_{\mathrm{asym}}(X)$ is locally path connected.* Every neighbourhood of $x \in X$ in $X$ is a
neighbourhood of $x$ in the open subspace $X \subseteq S_{\mathrm{asym}}(X)$ and therefore contains a
path connected neighbourhood lying inside $X$. $\blacksquare$
