---
name: 'The Volterra property of a one-point Lindelöf extension'
kind: transfer
operator: one-point-lindelof-extension
rule: iff-all
property: volterra
status: lean
lean: TopologyByExample.LindelofExtension.volterra_iff
---
## Statement

The [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
$L(X)$ is [Volterra](../properties/volterra.md) if and only if $X$ is Volterra.

## Proof

The property passes to the [open subspace](open-subspace-volterra.md) $X$.
Conversely, let $X$ be Volterra. Any two dense $G_\delta$ sets of $L(X)$
have dense $G_\delta$ traces on $X$, so their intersection meets every open
set meeting $X$. The only remaining nonempty open set could be $\{\infty\}$.
If this is open, both dense sets contain $\infty$. $\blacksquare$
