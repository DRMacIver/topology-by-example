---
value: true
status: lean
lean: TopologyByExample.Spaces.CompactBooleanHomeoSpace.metrizableSpace
---
Each $R_n$ is a subspace of the Hilbert cube, so it has a countable base. Write $\infty$ for the point at infinity. Let $\mathcal N$ consist of the singleton $\{\infty\}$ and of the images in the space of the members of countable bases of all the copies of the sets $R_n$. Then $\mathcal N$ is countable, and for every point $x$ and every open set $U\ni x$ there is $N\in\mathcal N$ with $x\in N\subseteq U$. So $\mathcal N$ is a countable network. A [compact](compact.md) [Hausdorff](t2.md) space with a countable network [is second countable](../../theorems/compact-hausdorff-countable-network-second-countable.md), and compact Hausdorff spaces are regular, so the space is metrizable, since [regular Hausdorff second countable spaces are metrizable](../../theorems/regular-t2-second-countable-implies-metrizable.md). $\blacksquare$
