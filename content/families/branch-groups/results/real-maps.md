---
name: 'Real factorisation and countable translates'
order: 10
status: lean
lean: TopologyByExample.ThinBranch.real_maps
---
## Statement

Real factorisability of $G$ and $\omega$-narrowness of $G$ are each
equivalent to thinness of $B$. Here $\omega$-narrowness means that
countably many translates of any identity neighbourhood cover $G$.

## Proof

*From thinness to the group properties.* Let $f:G\to\mathbb R$ be
continuous. Its fibres are open by the [P-space property](../values/p-space.md).
Choose a basic test at each point on which $f$ is constant.
By [Lindelöfness](covers.md) countably many of these neighbourhoods
cover $G$. Take a countable $S$ containing all their tested letters.

The map $x\mapsto x\cap T_S$ is a homomorphism into $G$ by
[restriction](centres.md). Its image is [countable](traces.md)
and discrete, since testing $T_S$ suffices to isolate each point
there. This test also gives continuity of the projection to the
image. Agreement there implies equal values of $f$, so $f$ factors
through this countable discrete group. Real factorisability
[implies $\omega$-narrowness](../../../theorems/real-factorization-narrow.md).

*From the group properties to thinness.* It suffices to assume
$\omega$-narrowness. For countable $S$ the points vanishing on
$T_S$ form an open subgroup. Its countably many cosets distinguish
the paths of all branches in $B\cap S^{\mathbb N}$, giving thinness. $\blacksquare$
