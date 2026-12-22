---
name: Integral homology at and above the height of a finite T₀ space
kind: general
concerns:
  properties: [finite, t0, torsion-free-homology]
status: lean
lean: TopologyByExample.FiniteT0.homology_of_height
---
## Statement

Let $X$ be a [finite](../properties/finite.md) [T₀](../properties/t0.md)
space. Order its points by $x\le y$ if $x\in\overline{\{y\}}$.
If every chain has at most $n+1$ points, then $H_n(X;\mathbb Z)$
is torsion-free and $H_k(X;\mathbb Z)=0$ for all $k>n$.

## Proof

Use integral coefficients throughout. We induct on the number of points
of $X$, allowing $n$ to vary. All homology groups vanish for the empty
space. Since $X$ is finite, the least open neighbourhood of each point
$x$ is its principal upper set $\{y:x\le y\}$. Thus for $n=0$ the
space is discrete. Its singular chain complex splits as a direct sum
of those of its points, giving free abelian homology in degree zero and
zero in higher degrees.

Suppose $X$ is nonempty and $n>0$. Take a minimal point $b$ and the
open cover by $U=\{x:b\le x\}$ and $V=X\setminus\{b\}$. The space $U$
contracts to $b$ by the homotopy that stays at the identity until the
final time and then sends everything to $b$. This is continuous since
the only neighbourhood of $b$ in $U$ is $U$. Every chain in
$W=U\cap V$ has at most $n$ points, since we can put $b$ before it.

For $k\ge n$, the Mayer–Vietoris sequence gives an exact sequence
$$
0\longrightarrow H_k(V)\longrightarrow H_k(X)
  \longrightarrow H_{k-1}(W).
$$
Indeed $H_k(U)=0$ by contractibility and $H_k(W)=0$ by induction.
For $k>n$ both outer groups $H_k(V)$ and $H_{k-1}(W)$ vanish by
induction, so $H_k(X)=0$. For $k=n$ both outer groups are torsion-free.
Every torsion element of $H_n(X)$ therefore maps to zero in $H_{n-1}(W)$,
so comes from $H_n(V)$. By injectivity its preimage is torsion, hence
zero. $\blacksquare$
