---
name: Fundamental groups of two-pole extensions of Artinian spaces
kind: general
concerns:
  operators: [two-pole-extension]
  properties: [artinian, path-connected, abelian-fundamental-group, finite-fundamental-group, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.TwoPoleExtension.group_tests
---
## Statement

Let $X$ be a nonempty [Artinian](../properties/artinian.md) space.
It has finitely many path components, say $k$. Then the
[two-pole extension](../operators/two-pole-extension.md) $S(X)$ has
first Betti number $k-1$. Its fundamental group is
[torsion-free](../properties/torsion-free-fundamental-group.md),
[abelian](../properties/abelian-fundamental-group.md) precisely when
$k\le 2$, and [finite](../properties/finite-fundamental-group.md)
precisely when $X$ is [path connected](../properties/path-connected.md).

## Proof

There is a [finite dense subset](artinian-implies-hereditarily-separable.md)
of $X$, and each path component
is open because $X$ is [Alexandrov](artinian-implies-alexandrov.md).
Thus there are only finitely many path components.

Deleting one pole at a time gives a cover of $S(X)$ by two
[contractible](open-extension-contractible.md) open sets meeting
in [a copy of $X$](two-pole-extension-open-embedding.md). The
extension is path connected. With rational coefficients the
Mayer–Vietoris sequence gives the exact sequence
\[
0\longrightarrow H_1(S(X))\longrightarrow H_0(X)
\longrightarrow \mathbb Q^2\longrightarrow \mathbb Q
\longrightarrow 0.
\]
Since $H_0(X)$ has dimension $k$, the first Betti number is $k-1$.

The extension is [Artinian](two-pole-extension-artinian.md) and
has [covering dimension at most one](two-pole-extension-dim-at-most-one.md),
so its fundamental group is [free](artinian-dimension-one-free-fundamental-groups.md).
Abelianising and tensoring with the rationals shows that its rank
equals the first Betti number. A free group is torsion-free,
abelian exactly in ranks zero and one, and finite only in rank zero.
$\blacksquare$
