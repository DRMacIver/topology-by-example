---
name: A two-pole extension is locally path connected iff the space is
kind: transfer
operator: two-pole-extension
rule: iff-all
property: locally-path-connected
status: lean
lean: TopologyByExample.TwoPoleExtension.locallyPathConnectedSpace_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ is
[locally path connected](../properties/locally-path-connected.md) if and only if $X$ is
locally path connected.

## Proof

*If $X$ is locally path connected.* Every point of $X$ has a neighbourhood base of path
connected subsets in the [open subspace $X$](two-pole-extension-open-embedding.md), which
remain path connected neighbourhoods in $S(X)$. Each pole $p$ has the least open
neighbourhood $X \cup \{p\}$, which is [contractible](open-extension-contractible.md) and
hence path connected.

*If $S(X)$ is locally path connected.* Given $x \in X$ and a neighbourhood $V$ of $x$ in
$X$, $V$ is also a neighbourhood of $x$ in $S(X)$ because
[$X$ is open in $S(X)$](two-pole-extension-open-embedding.md). Thus $V$ contains a path
connected neighbourhood $W$ of $x$ in $S(X)$, and since $W \subseteq X$, $W$ is a path
connected neighbourhood of $x$ in $X$. $\blacksquare$
