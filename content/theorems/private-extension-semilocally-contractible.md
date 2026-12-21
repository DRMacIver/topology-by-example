---
name: Semilocal contractibility in private extensions
kind: transfer
operator: private-extension
rule: iff-all
property: semilocally-contractible
status: lean
lean: TopologyByExample.PrivateExtension.semiContractible_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$
is [semilocally contractible](../properties/semilocally-contractible.md)
if and only if $X$ is.

## Proof

Take a neighbourhood $U$ of $x$ whose inclusion in
$X$ is nullhomotopic. Its inverse image under projection is a
neighbourhood of every point over $x$. The
[deformation onto the original copy](private-extension-acyclic.md)
moves this neighbourhood into $U$, where the given homotopy
contracts it in $X$.

Conversely, restrict a neighbourhood in the extension to the
original copy and project the nullhomotopy of its inclusion
back to $X$. $\blacksquare$
