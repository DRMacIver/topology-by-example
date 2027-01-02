---
name: 'Borel and continuous relabellings of compactified branches'
kind: general
concerns:
  properties: [alpha-1, alpha-2, hurewicz]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Branch.one_iff_relabelling
---
## Statement

Let $K(T)$ be the compactified [Ψ-space](../families/psi-spaces/index.md)
of the branches of $T\subseteq 2^{\mathbb N}$. The following are
equivalent.

1. $K(T)$ has [$\alpha_1$](../properties/alpha-1.md).
2. $K(g[T])$ has [$\alpha_2$](../properties/alpha-2.md) for every
   Borel injection $g:T\to 2^{\mathbb N}$ with continuous inverse
   on its image.

## Proof

*From $\alpha_1$ to relabellings.* In fact $K(g[T])$ has
$\alpha_1$ for any Borel map $g:T\to 2^{\mathbb N}$. The
[Borel bound criterion](alpha-branch-borel.md) gives this by
composition. A set almost containing each infinite row meets
each infinitely, so $\alpha_1$ implies $\alpha_2$.

*From relabellings to $\alpha_1$.* Identify binary sequences with their
supports. Let $\mathrm{Fin}$ consist of the finite supports.
If $U$ consists of infinite supports and $K(U)$ has $\alpha_2$,
the [missing-path test](alpha-branch-two.md) with $\mathrm{Fin}$
covers $U$ by countably many compact sets of infinite supports.
Increasing enumeration is continuous there, since any initial
segment of the enumeration is fixed by finitely many bits. On each
compact set all enumeration coordinates are bounded. A diagonal
bound works eventually on their union.

Now take any Borel map $f:T\to\mathbb N^{\mathbb N}$. Send $x$
to the characteristic function $g(x)$ of the range of
$$
h_x(n)=2\left(n+\sum_{i\le n} f(x)(i)\right)+x(n).
$$
These positions increase strictly. The bit at $k$ tests only
positions $n\le k$, so $g$ is Borel. Reading the parity of the
increasing enumeration continuously recovers $x$. Condition 2
therefore gives a common eventual bound on the functions $h_x$,
hence on $f[T]$. This proves condition 1. $\blacksquare$

*Continuous relabellings.* If $K(Y)$ has $\alpha_2$ for every
homeomorphic copy $Y$ of $T$ in Cantor space, then $T$ is
[Hurewicz](../properties/hurewicz.md). Indeed for continuous $f$
the same construction gives a homeomorphic copy, so every
continuous Baire image is eventually bounded. Apply the
[continuous image criterion](selection-continuous-images.md),
since $T$ has a countable clopen base and is therefore
[Lindelöf](second-countable-implies-lindelof.md).

Conversely every homeomorphic copy of a Hurewicz
[$\lambda$-set](psi-branches-pseudonormal.md) is again
Hurewicz and a $\lambda$-set. These properties give the
[two tests for $\alpha_2$](alpha-branch-two.md).

Allowing [deletions as well as continuous maps](alpha-branch-hereditary.md)
characterises hereditary Hurewicz selection.
