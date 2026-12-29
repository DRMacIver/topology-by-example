---
name: 'σ-locally finite $\pi$-bases in finite support extensions'
kind: transfer
operator: finite-support-extension
rule: iff-all
property: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.FiniteSupportExtension.sigmaLocallyFinitePiBase_iff
---
## Statement

The [finite support extension](../operators/finite-support-extension.md)
$F(X)$ has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
if and only if $X$ has one.

## Proof

*From $X$ to the extension.* Start with a σ-locally finite $\pi$-base
of $X$. Its members are [open in $F(X)$](finite-support-extension-open-embedding.md)
and its locally finite families
[remain locally finite](finite-support-extension-locally-finite-families.md).
They refine each open set meeting $X$ by refining its trace.
Add the single open set $\{v_\varnothing\}$ as a further family.
Every open set containing a vertex contains $v_\varnothing$, so this
suffices for all remaining nonempty open sets.

*From the extension to $X$.* The
[open subspace $X$](finite-support-extension-open-embedding.md)
[inherits a σ-locally finite $\pi$-base](sigma-locally-finite-pi-base-open-subspace.md).
$\blacksquare$
