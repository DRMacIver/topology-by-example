---
value: false
status: lean
lean: TopologyByExample.TaggedCocountable.notGenerated
---
Suppose $X$ is compactly generated. So is its closed subspace $L$.
Indeed, if $A\subseteq L$ passes the compact Hausdorff tests for
closedness in $L$, restrict each test map into $X$ to the closed
preimage of $L$. Its preimage of $A$ is then closed in the whole
domain, so $A$ is closed in $X$ and hence in $L$.

Now $K$ would be [compactly generated as an open subspace](../../theorems/open-subspace-k2.md)
of $L$. Since $K$ is [$k_2$-Hausdorff](../reals-cocountable-point/k2-hausdorff.md),
it would then be [weak Hausdorff](../../theorems/k2-space-k2-hausdorff-implies-cgwh.md),
a [contradiction](../reals-cocountable-point/weak-hausdorff.md). $\blacksquare$
