---
name: Strategically Menger Bernstein extensions
kind: transfer
operator: bernstein-extension
conditions: [arg1.nonempty, arg2.nonempty]
rule: iff-all
property: strategically-menger
status: lean
lean: TopologyByExample.BernsteinExtension.strategicMenger_iff
---
## Statement

Let $X$ and $N$ be nonempty. The [Bernstein extension](../operators/bernstein-extension.md) $\mathcal B(X,N)$ is [strategically Menger](../properties/strategically-menger.md) if and only if $X$ and $N$ are.

## Proof

The space $X$ and the copies of $N$ are closed subspaces of the extension. A winning strategy passes to a closed subspace by adding
the complement of the subspace to the open sets.

Conversely, let $X$ and $N$ be strategically Menger. Let $L(X)$ be the [private sequence
extension](../operators/finite-leaf-extension.md) of $X$, with isolated points $d(x,n)$. Let $F=\omega_1\cup\{\infty\}$, where the
points of $\omega_1$ are isolated and the neighbourhoods of $\infty$ are the sets with countable complement that contain $\infty$.
Let $\pi\colon L(X)\to X$ be the projection, and let $\{0,1\}$ be discrete. Define a map
$$
g\colon L(X)\times N\times F\times\{0,1\}\to\mathcal B(X,N)
$$
as follows. Let $g(x,p,c,1)=x$ for $x\in X$, and let $g(d(x,n),p,c,1)$ be the point $p$ of $N_{x,n}$. Let $g(y,p,\infty,0)=\pi(y)$,
and let $g(y,p,\alpha,0)$ be the point $p$ of $N_\alpha$. This map is onto, since $X$ and $N$ are nonempty.

*The map $g$ is continuous.* Let $U$ be open in the extension. Let $x\in U\cap X$, and let $W\subseteq U\cap X$ be a neighbourhood of
$x$ such that $U$ misses only finitely many private copies of points of $W$. Then $g(y,p,c,1)\in U$ for all $p$, all $c$ and all $y$ in
the neighbourhood of $x$ in $L(X)$ consisting of $\pi^{-1}(W)$ without the finitely many corresponding points $d(z,n)$. Also,
$g(y,p,c,0)\in U$ if $\pi(y)\in U$ and $c$ is $\infty$ or an ordinal $\alpha$ for which $U$ contains $N_\alpha$. These $c$ form a
neighbourhood of $\infty$. At the remaining points the first or the third coordinate is isolated and determines a copy, and the trace
of $U$ on this copy is open.

*The product is strategically Menger.* The space $L(X)$ [is strategically Menger](finite-leaf-extension-menger-games.md). In $F$ the
second player first selects a set containing $\infty$, which misses only countably many points, and covers these one after the
other. The discrete space $\{0,1\}$ is finite. [Finite products](product-strategically-menger.md) of strategically Menger spaces are
strategically Menger. A continuous image of a strategically Menger space is strategically Menger, because covers can be pulled back
and the selected sets are preimages of members of the original cover. $\blacksquare$
