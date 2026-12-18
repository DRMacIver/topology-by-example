---
name: A two-pole extension is locally connected iff the space is
kind: transfer
operator: two-pole-extension
rule: iff-all
property: locally-connected
status: lean
lean: TopologyByExample.TwoPoleExtension.locallyConnectedSpace_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ is
[locally connected](../properties/locally-connected.md) if and only if $X$ is locally
connected.

## Proof

*If $X$ is locally connected.* Every point of $X$ has a neighbourhood base of connected
open sets in the [open subspace $X$](two-pole-extension-open-embedding.md), which remain
open and connected in $S(X)$. Each pole $p$ has the least open neighbourhood
$X \cup \{p\}$, which is [contractible](open-extension-contractible.md) and therefore
connected.

*If $S(X)$ is locally connected.* Because
[$X$ is an open subspace of $S(X)$](two-pole-extension-open-embedding.md), $X$ inherits
local connectedness. $\blacksquare$
