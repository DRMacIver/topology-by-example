---
property: compact-open-homeo-group
value: false
when: [no-test-set]
status: lean
lean: TopologyByExample.PeriodicMotion.Space.not_compactOpenHomeoGroup
---
Suppose that the group $H$ of homeomorphisms of $X$ is a topological group with the
[compact-open topology](../../../glossary/compact-open-topology.md). By property 3 of
[the topologies](../results/topologies.md) all compact sets are finite, so this is the
topology of pointwise convergence.

Take $A$, $e$ and $s_v$ as in the theorem on [translations](../results/translations.md), and give
$A$ the topology for which $e$ is a homeomorphism onto the subspace $e(A)$ of $X$. We show that $A$ is a
topological group.

*The map $v\mapsto s_v$ from $A$ to $H$ is continuous.* We must show that $v\mapsto s_v(x)$ is
continuous for each $x\in X$. If $x\notin e(A)$, this map is constant. If $x=e(w)$, then
$s_v(x)=e(v+w)=s_w(e(v))$, and $s_w$ is a homeomorphism.

*The operations of $A$ are continuous.* Evaluation at the point $e(0)$ is continuous on $H$. So
$$
(v,w)\mapsto s_vs_w(e(0))=e(v+w),\qquad v\mapsto s_v^{-1}(e(0))=e(-v)
$$
are continuous, and hence so are addition and $v\mapsto -v$ in $A$.

*Contradiction.* [Topological groups are completely regular](../../../theorems/admits-group-implies-completely-regular.md),
and $A$ is $T_1$ as a subspace of $X$. Thus $A$ is regular and Hausdorff, and so two distinct points have
neighbourhoods with disjoint closures, which means that $e(A)$ is a Urysohn space. Choose $v\ne 0$ in $A$. Since $v+w\ne w$
for all $w\in A$, the set $e(A)$ consists exactly of the points moved by $s_v$. By
property 5 of [the topologies](../results/topologies.md) this subspace is not Urysohn. $\blacksquare$
