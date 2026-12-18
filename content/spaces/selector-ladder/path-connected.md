---
value: false
status: lean
lean: TopologyByExample.SelectorLadder.not_pathConnected
---
First suppose a choice $e(n,A_n)$ of one bridge per level converges to
$p$. Form the set
$$
B=\{i:\{n:i\in A_n\}\in\mathcal G\}.
$$
For each $k$ choose $n_k\ge k$ with $A_{n_k}\cap[0,k)=B\cap[0,k)$.
If $B\notin\mathcal G$, also require $n_k\notin B$. This is possible
since each of the finitely many conditions holds on a member of
$\mathcal G$.

Delete the bridges $e(n_k,A_{n_k})$ for all $k$. The remaining set
is open. Indeed, for $D\notin\mathcal G$ with $D\ne B$, fix a coordinate
$i$ on which $D$ and $B$ differ. For $k>i$ we have
$D_{n_k}\ne A_{n_k}$, so at most finitely many prescribed bridges for
$D$ have been deleted. If $D=B\notin\mathcal G$, all $n_k$ lie outside
$D$. This neighbourhood of $p$ misses the chosen bridges at unboundedly
many levels, contradicting convergence.

Now a path from $v_0$ to $p$ must meet some bridge at every level $n$.
If it missed them all at level $n$, the vertices through $v_n$ with
bridges below level $n$ and the vertices from $v_{n+1}$ onwards with
bridges above level $n$ and the tip would separate its image. Choose
one bridge per level in the image. Outside any open neighbourhood of
$p$ the image is compact, hence [finite](coherent.md). This would make
the chosen bridges converge to $p$, which is impossible. $\blacksquare$
