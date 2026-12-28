---
name: Small loops in private extensions
kind: transfer
operator: private-extension
rule: iff-all
property: semilocally-simply-connected
status: lean
lean: TopologyByExample.PrivateExtension.semiSimple_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$ is
[semilocally simply connected](../properties/semilocally-simply-connected.md)
if and only if $X$ is.

## Proof

Suppose $X$ is semilocally simply connected. At an original point
$x$ take a neighbourhood $U$ in $X$ whose loops based at $x$
contract in $X$, and expand it to $E(U)$ by adding the leaves
above its points. For a loop in $E(U)$ based at $x$, leave it fixed
until the final instant of the homotopy, then move each leaf to
the point below it. This is continuous, since every neighbourhood
of an original point contains both its leaves. The endpoints stay
fixed. The resulting loop lies in $U$ and contracts in $X$.
At an isolated leaf take its singleton neighbourhood.

Conversely, restrict a witnessing neighbourhood in the extension
to the original copy. Projecting the based contractions back to
$X$ gives the required contractions there. $\blacksquare$
