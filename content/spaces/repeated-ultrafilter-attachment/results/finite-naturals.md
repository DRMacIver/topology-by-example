---
name: Compact Hausdorff images meet only finitely many isolated points
status: lean
lean: TopologyByExample.WeakHausdorffCopies.finite_naturals
---
## Statement

If $K$ is compact Hausdorff and $f:K\to X$ is continuous, then
$f(K)\cap\mathbb N$ is finite.

## Proof

Map $X$ to the [space of ultrafilters](../../stone-cech-naturals/index.md)
$\beta\mathbb N$ by sending $n$ to its principal ultrafilter $\hat n$
and $(i,x)$ to $\pi(x)$. This map $r$ is continuous. The preimage of
the basic clopen $\widehat B$ is
$B\sqcup(\mathbb N\times\pi^{-1}(B^*))$, which is open.

Suppose $A=f(K)\cap\mathbb N$ is infinite. For each $n\in A$ choose
$k_n$ with $f(k_n)=n$ and extend this choice arbitrarily to a map
$\mathbb N\to K$. By the
[extension property](../../stone-cech-naturals/results/universal-property.md)
this map extends continuously to $g:\beta\mathbb N\to K$.

The map $r\circ f\circ g$ fixes each $\hat n$ for $n\in A$. Its fixed
point set is closed since $\beta\mathbb N$ is Hausdorff. It therefore
contains $A^*$, since each basic neighbourhood of a member of $A^*$
contains some $\hat n$ with $n\in A$. In particular $f\circ g$ sends
$A^*$ into $\mathbb N\times F$. Projecting to $F$ gives a continuous
section of $\pi$ over $A^*$. This contradicts the choice of $\pi$,
since $A^*$ is [nonempty](../../stone-cech-remainder/results/clopen-inclusion.md)
and clopen. $\blacksquare$
