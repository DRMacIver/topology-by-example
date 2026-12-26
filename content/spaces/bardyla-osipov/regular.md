---
value: true
status: lean
lean: instance
---
We use the [regularity criterion for Wallman extensions](../../theorems/bardyla-osipov-wallman-regular.md) with $\kappa=\aleph_0$. We need $H$ to have closed singletons and to be [totally $\aleph_0$-normal](../../theorems/bardyla-osipov-total-normality.md).

*The chain.* Each of the ordinal intervals $[0,\omega_2]$ and $[0,\omega_3]$ is [compact](../../theorems/complete-linearly-orderable-implies-compact.md) and [Hausdorff](../../theorems/linearly-orderable-implies-t2.md). Their product is [compact](../../theorems/product-compact.md) and [Hausdorff](../../theorems/product-t2.md), so it is [normal](../../theorems/compact-t2-implies-normal.md) and, since its points are closed, regular. Hence its subspace $P$ is [regular](../../theorems/subspace-regular.md) and T₁. Moreover $\omega_2$ and $\omega_3$ are [regular cardinals](../../glossary/ordinal-and-cofinality.md), so a countable set of ordinals below either is bounded strictly below it. Thus [the plank is ω-bounded](../../theorems/bardyla-osipov-plank-bounded.md). Its Jones chain $J$ is therefore [regular](../../theorems/jones-chain-regular.md), [T₁](../../glossary/jones-chain.md) and [ω-bounded](../../theorems/bardyla-osipov-jones-bounded.md).

*The lists.* Each $\phi_w$ is injective away from $a,b$, so the preimage of any singleton is finite and hence closed in $J$. Thus $H$ has closed singletons. Since $J$ is regular, T₁ and ω-bounded, [the space of lists is totally $\aleph_0$-normal](../../theorems/bardyla-osipov-list-normality.md). The criterion now gives regularity of $B$. $\blacksquare$
