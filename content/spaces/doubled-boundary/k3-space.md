---
value: false
status: lean
lean: TopologyByExample.DoubledBoundary.not_three
lean_proof: TopologyByExample.DoubledBoundary.not_three required_pos_ch
---
Let $C\subseteq X$ be compact and put $A=C\cap\mathbb N$. We claim
that $C$ contains [$P_A(f)$](index.md). Given $x\in P_A(f)$, take
a witnessing $p\in A^*$. Viewed as an ultrafilter on $X$, it contains
$C$, so has a limit in $C$. No isolated natural number can be a limit.

For every $y\in Y\setminus\{x\}$ choose $B\in p$ and an open
neighbourhood $W$ of $y$ in $Y$ disjoint from $f[B^*]$. Then
$W\cup(\mathbb N\setminus B)$ is open in $X$. Indeed, a free
ultrafilter mapped into $W$ cannot contain $B$, so must contain
its complement. This neighbourhood rules out convergence to $y$,
leaving $x$ as the only possible limit. Thus $x\in C$.

If $C$ is also Hausdorff, $A$ must be finite, since otherwise
$P_A(f)$ is non-Hausdorff by the [choice of $f$](results/attaching-map.md).
Hence $\mathbb N$ meets every compact Hausdorff subspace in a
[closed](t1.md) set. Yet $\mathbb N$ is not closed in $X$, since
every free ultrafilter converges in $X$ to its image under $f$.
$\blacksquare$
