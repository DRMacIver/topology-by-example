---
value: true
status: lean
lean: TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
---
Write $N$ for the Niemytzki plane and $A = \{(q, 0) : q \in \mathbb{Q}\}$, so that $X = H \cup A$.
We show first that $X$ is metrizable, and then that it is completely metrizable.

*$X$ is regular and Hausdorff.* The Niemytzki plane is [Hausdorff](../niemytzki-plane/t2.md) and
[completely regular](../niemytzki-plane/completely-regular.md), hence regular, since
[completely regular spaces are regular](../../theorems/completely-regular-implies-regular.md). So
its subspace $X$ is Hausdorff, since [subspaces of Hausdorff spaces are Hausdorff](../../theorems/subspace-t2.md),
and regular, since [subspaces of regular spaces are regular](../../theorems/subspace-regular.md).

*$X$ is second countable.* Let $\mathcal{B}_1$ be the family of Euclidean open discs with rational
centre and rational radius that lie in $H$, and $\mathcal{B}_2$ the family of the sets
$\{(q, 0)\} \cup D_{1/n}(q)$ with $q \in \mathbb{Q}$ and $n \ge 1$. Both are countable, and their
members are open in $X$: the discs because $H$
[is an open subspace of $N$ with its Euclidean topology](../niemytzki-plane/results/open-half-plane-euclidean.md),
the sets of $\mathcal{B}_2$ because they are basic neighbourhoods of $(q, 0)$ in $N$ and contain,
for each of their points in $H$, a Euclidean disc about it. Let $U$ be open in $X$ and $p \in U$.
If $p \in H$, then $U$ contains a Euclidean open disc about $p$ lying in $H$, and inside it a
member of $\mathcal{B}_1$ containing $p$. If $p = (q, 0)$, then $U$ contains some
$\{p\} \cup D_r(q)$, and hence $\{p\} \cup D_{1/n}(q)$ for $1/n < r$, since the discs $D_s(q)$
increase with $s$. So $\mathcal{B}_1 \cup \mathcal{B}_2$ is a countable base.

So $X$ is metrizable, since
[regular Hausdorff second countable spaces are metrizable](../../theorems/regular-t2-second-countable-implies-metrizable.md).

*$X$ is completely metrizable.* The subspace $H$ of $X$ carries its Euclidean topology, as it does
in $N$. It is an open subset of the complete metric space $\mathbb{R}^2$, and an open set is a
$G_\delta$ set, so $H$ is completely metrizable, since
[a $G_\delta$ subset of a completely metrizable space is completely metrizable](../../theorems/g-delta-completely-metrizable.md).
The subspace $A$ is discrete, since $\{(q, 0)\} \cup D_1(q)$ is open and meets $A$ only in $(q, 0)$;
so $A$ is completely metrizable, since
[discrete spaces are completely metrizable](../../theorems/discrete-implies-completely-metrizable.md).
As $X = H \cup A$ is metrizable, it is completely metrizable, by the theorem that
[a metrizable space that is the union of two completely metrizable subspaces is completely metrizable](../../theorems/completely-metrizable-union.md).
$\blacksquare$
