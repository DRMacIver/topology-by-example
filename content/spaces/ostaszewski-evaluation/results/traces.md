---
name: Closed traces on compact Hausdorff images
order: 2
status: lean
lean: TopologyByExample.OstaszewskiEvaluation.shared_trace
---
## Statement

If $C$ is compact Hausdorff and $f:C\to B$ is continuous, then
$f(C)\cap S$ is closed in the [split space](../index.md) $B$.

## Proof

The compactified rationals $V$ are
[KC](../../../theorems/one-point-compactification-domain-transfers.md)
and therefore [weak Hausdorff](../../../theorems/kc-space-implies-weak-hausdorff.md).
The latter property passes to
[powers](../../../theorems/weak-hausdorff-powers.md),
[products](../../../theorems/product-weak-hausdorff.md) and subspaces,
so $B\subseteq K\times V^{\omega_1}$ is weak Hausdorff. In particular
$f(C)$ is closed in $B$.

The set $\pi(f(C))$ is compact in the Hausdorff space $K$, so its
trace $F$ on $O$ is closed in $O$. If $F$ were uncountable, it would
contain a tail $T_\alpha$ by the
[defining property of Ostaszewski's space](../../ostaszewski-compactification/index.md).
But then the $\alpha$th coordinate of $f$ would map $C$ onto $V$.
Indeed $h_\alpha$ takes every value on $T_\alpha\setminus\{z_\alpha\}$,
where this coordinate is prescribed. Such a surjection is impossible.
A continuous image of a compact Hausdorff space in a weak Hausdorff
space is [Hausdorff](../../../theorems/weak-hausdorff-compact-hausdorff-image.md),
while [$V$ is non-Hausdorff](../../opc-rationals/index.md).

Thus $F$ is countable. Since it is closed in the countably compact
space $O$, it is countably compact and hence compact. It is therefore
closed in $K$, and $f(C)\cap S=f(C)\cap\pi^{-1}(F)$ is closed in $B$.
$\blacksquare$
