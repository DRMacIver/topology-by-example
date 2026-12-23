---
value: true
status: lean
lean: TopologyByExample.BucketHandle.BetaCopyRefinement.sequentiallyDiscreteSpace
---
Let $(u_n)$ converge to $x$ in $Y$. Suppose that $u_n\ne x$ for infinitely many $n$. A closed subset of $Y$ that does not contain $x$ contains $u_n$ for only finitely many $n$. Let $S$ be the set of all terms different from $x$. It contains $u_n$ for infinitely many $n$, so it is not closed. Hence $S$ is infinite. The Hausdorff space $\beta P$ has no isolated points, so $S$ contains an infinite nowhere dense set $N$ (see the [proof that separable refinements are anticompact](../../families/separable-maximal-refinements/values/anticompact.md)). Since [nowhere dense sets are members of $\mathcal M$](../../theorems/maximal-codense-ideals.md), we have $N\in\mathcal M$.

By (2) of the [description of the space](index.md) the set $N\setminus H$ is closed in $Y$, and it does not contain $x$. So it is finite, and $N\cap H$ is infinite. Hence there is a subsequence of $(u_n)$ with terms in $N\cap H$. The set $H$ is closed in $Y$, so $x\in H$, and the subsequence converges to $x$ in $H$. By (1) of the [description of the space](index.md) the space $H$ is homeomorphic to $\beta\mathbb N$, which is [extremally disconnected](../stone-cech-naturals/extremally-disconnected.md). [Extremally disconnected Hausdorff spaces are sequentially discrete](../../theorems/extremally-disconnected-t2-implies-sequentially-discrete.md). So almost all terms of the subsequence are equal to $x$. But $x\notin N$, a contradiction. $\blacksquare$
