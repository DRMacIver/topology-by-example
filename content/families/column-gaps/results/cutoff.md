---
name: A test for pseudonormality
order: 7
status: lean
lean: TopologyByExample.ColumnGap.Data.pseudonormalSpace_iff
---
## Statement

The space $Y$ is [pseudonormal](../../../properties/pseudonormal.md) if
and only if its layer increments admit a common cutoff.

## Proof

*From a common cutoff to pseudonormality.* Choose a
[countable clopen set](clopen.md) $W$ containing all column limits.
The space $Y$ is [zero-dimensional](../values/zero-dimensional.md),
hence [completely regular](../../../theorems/zero-dimensional-implies-completely-regular.md)
and [regular](../../../theorems/completely-regular-implies-regular.md).
Thus $W$ is [regular and Lindelöf](../../../theorems/countable-implies-lindelof.md)
and therefore [paracompact](../../../theorems/regular-lindelof-implies-paracompact.md).

The complement of $W$ is a [closed subspace](../../../theorems/closed-subspace-countably-paracompact.md)
of the [countably paracompact](../../two-sided-gaps/values/countably-paracompact.md)
space $X$. Hence [both parts](../../../theorems/paracompact-implies-countably-paracompact.md)
are countably paracompact. So is their
[disjoint sum](../../../theorems/sum-countably-paracompact.md) $Y$.
Regularity and countable paracompactness now give
[pseudonormality](../../../theorems/regular-countably-paracompact-implies-pseudonormal.md).

*From pseudonormality to a common cutoff.* The countable closed set of column
limits and the union of the two [closed ordinal sides](ordinal-sides.md)
have disjoint open neighbourhoods $U$ and $V$, respectively. For each
$n$ take $g(n)$ with $T(n,g(n))\subseteq U$.

On either side $V$ contains all but finitely many points of each increment
$C_s(\alpha)\setminus C_s(0)$. Indeed, use induction on $\alpha$. At
$0$ the increment is empty. At $\alpha>0$ a block in $V$ with lower
endpoint $\beta$ covers all but finitely many points of
$C_s(\alpha)\setminus C_s(\beta)$. The induction hypothesis handles
$C_s(\beta)\setminus C_s(0)$. Since all points at or above the cutoff
belong to $U$, only finitely many points of each increment lie there.
$\blacksquare$
