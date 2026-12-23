---
value: true
status: lean
lean: TopologyByExample.PairedMoore.tychonoff
---
A sum of two Tychonoff spaces is Tychonoff, since sums preserve [the Hausdorff property](../../theorems/sum-t2.md) and
[complete regularity](../../theorems/sum-completely-regular.md). Fix $i$ and write $p_\beta=p^i_\beta$. We show that the $i$th summand embeds in the Tychonoff space
$(\mathbb R/\mathbb Z)^{\omega_1}$. Its topology is induced by the map $\beta\mapsto p_\beta$, so it suffices that
this map is injective.

Let $\beta<\beta'$. The coordinate of $p_\beta$ at $\beta$ is $0$. The coordinate of $p_{\beta'}$ at $\beta$ is
$kz_\beta$ for some positive integer $k$. It is nonzero, since the family $(z_\alpha)$ is linearly independent
over $\mathbb Z$. $\blacksquare$
