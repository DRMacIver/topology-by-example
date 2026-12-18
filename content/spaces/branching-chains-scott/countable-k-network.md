---
value: true
status: lean
lean: TopologyByExample.BranchingChains.countableKNetwork
---
The subspace of tips is countable and Hausdorff. At $t_s$, use as
weak base sets the traces on the tips of $\uparrow x_{s,n}$.
Indeed a set of tips satisfying this weak base condition extends
to an open set by adjoining all chain points whose upper tips
all belong to the given set. Thus the tips have a
[countable $k$-network](../../theorems/countable-t2-weakly-first-countable-implies-countable-k-network.md).

Add all principal upper sets to this family. Given a compact set
$K$ inside an open set $U$, its upward closure is still compact and
contained in $U$. The tips of this upward closure form a compact
subspace, so finitely many network members cover them inside $U$.
Only finitely many chains meet $K$ away from the tips. For each of
these chains add the upper set of its lowest point in $K$. This
completes a finite cover of $K$ inside $U$.
