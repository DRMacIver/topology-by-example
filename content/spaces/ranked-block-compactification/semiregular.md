---
value: false
status: lean
lean: TopologyByExample.RelabelledBlocks.not_semiregular
lean_proof: "TopologyByExample.RelabelledBlocks.not_semiregular TopologyByExample.RankedBlocks.labels"
---
Let $V$ be a regular open neighbourhood of $\infty$, and put $K=X\setminus V$.
The set $K$ is compact, so [only finitely many blocks meet it
infinitely](countable-tightness.md). We claim that if $V$ omits the label of $A$,
then $A$ meets $K$ infinitely.

Suppose $x=\ell(A)$ lies in $K$ but $A\cap K$ is finite. Then
$(V\cap X)\cup\{x\}$ is open in $X$. The only extra requirement
comes from the block $A$, since the labels are distinct, and all
but finitely many points of $A$ belong to $V$. For the same reason
$x\in\overline V$. The displayed open set is open in the compactification
and contained in $\overline V$, contradicting
$x\notin V=\operatorname{int}\overline V$.

There are infinitely many labels, since finitely many countable blocks
could not form a maximal family on $X$. Some block $B$ therefore meets
the set of labels infinitely. The complement of $B\cup\{\ell(B)\}$ is
an open neighbourhood of $\infty$ by [compactness and closedness of the
completed block](kc-space.md). Since it omits infinitely many labels,
it contains no regular open neighbourhood of $\infty$. $\blacksquare$
