---
value: true
status: lean
lean: TopologyByExample.WeakHausdorffCopies.prespectral
---
## Proof

At the isolated points use singletons. Given $(i,x)$ in an open set
$B\sqcup W$, choose a [clopen neighbourhood](../../theorems/t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional.md)
$L$ of $x$ in $F$ with $\{i\}\times L\subseteq W$. The image $\pi(L)$
is open since $\pi$ is open, and closed since it is compact in the
Hausdorff space $\mathbb N^*$. Thus
[$\pi(L)=C^*$](../stone-cech-remainder/results/clopen-subsets.md)
for some $C\subseteq\mathbb N$. We may intersect $C$ with $B$ without
changing $C^*$, since $\pi(L)\subseteq B^*$.

Now $C\sqcup(\{i\}\times L)$ is an open neighbourhood of $(i,x)$
inside the given one. To see that it is compact, take any open cover.
Finitely many members cover $\{i\}\times L$. If their union meets the
natural numbers in $H$, then $C^*=\pi(L)\subseteq H^*$. Hence
[$C\setminus H$ is finite](../stone-cech-remainder/results/clopen-inclusion.md),
so finitely many more members suffice. $\blacksquare$
