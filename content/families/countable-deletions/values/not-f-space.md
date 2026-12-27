---
property: f-space
value: false
when: [regular, hereditarily-lindelof, hausdorff, frechet, large-region]
status: lean
lean: TopologyByExample.CountableDeletion.not_f_space
---
Suppose $X'$ is an F-space. It is
[cozero complemented](cozero-complemented.md), so it is
[basically disconnected](../../../theorems/f-space-cozero-complemented-implies-basically-disconnected.md).

Given any open $U$ of $X'$, let $V=X'\setminus\overline U$. Then
$X'\setminus\overline V$ is a cozero set by the
[zero-set closure property](../results/zero-closures.md). It contains
$U$ and lies in $\overline U$, so its closure is $\overline U$.
Basic disconnectedness makes this closure open. This would make $X'$
[extremally disconnected](not-extremally-disconnected.md), a contradiction. $\blacksquare$
