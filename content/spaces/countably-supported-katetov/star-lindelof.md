---
value: false
status: lean
lean: TopologyByExample.CountableTraces.not_starLindelof
---
By [local countability](locally-countable.md), star-Lindelöfness
would imply
[strong star-Lindelöfness](../../theorems/star-lindelof-locally-countable-imply-strongly-star-lindelof.md).

For every real $r$ take a cluster point $p_r$ of the sequence
$(r,n)$ in the column $C_r=\{r\}\times\mathbb N$, as in the proof
of [countable pracompactness](countably-pracompact.md).
It cannot be an isolated point because the sequence is injective.
Thus $p_r$ is an ultrafilter containing $C_r$. The columns are
disjoint, so the points $p_r$ are distinct and their neighbourhoods
$U_r=\{p_r\}\cup C_r$ are pairwise disjoint.

The added points form a closed discrete subspace, so the set
of selected points $p_r$ is closed. Adjoin its complement to the
family of $U_r$ to form an open cover. A set with full star in
this cover meets every $U_r$, since only $U_r$ contains $p_r$.
This is impossible for a countable set. $\blacksquare$
