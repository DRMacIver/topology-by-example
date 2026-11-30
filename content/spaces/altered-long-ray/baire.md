---
value: true
status: lean
lean: TopologyByExample.AlteredLongRay.baireSpace
---
Let $D_0, D_1, \dots$ be dense open subsets of $X$. Each $D_n \cap L$ is open in $L$, and dense in
$L$, since $L$ is open in $X$: a nonempty open subset of $L$ is open in $X$, so it meets $D_n$. The
long ray is [weakly locally compact](../long-ray/weakly-locally-compact.md) and, as the order
topology of [a linear order](../long-ray/linearly-orderable.md),
[Hausdorff](../../theorems/linearly-orderable-implies-t2.md); so it is
[regular](../../theorems/t2-weakly-locally-compact-implies-regular.md) and hence
[a Baire space](../../theorems/regular-weakly-locally-compact-implies-baire.md), and
$\bigcap_n (D_n \cap L)$ is dense in $L$. Since $L$ is dense in
$X$ (each $U_\alpha$ contains $(\alpha, \tfrac12)$), this intersection is dense in $X$, and so is the
larger set $\bigcap_n D_n$. $\blacksquare$
