---
name: Affine neighbourhoods where an edge meets a plane in dimension three
kind: general
concerns: {properties: [compact, locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.Sweep.edge_position_three
---
## Statement

In $\mathbb R^3$ with the maximum norm put
$P=\mathbb R^2\times\{0\}$. Let $K$ be a
[compact](../properties/compact.md) subset of a nondegenerate line
segment in $P$, and $H$ a compactly supported homeomorphism of
$\mathbb R^3$. Given an open set $O$ containing $H(K)$ and
$\varepsilon>0$, there is a homeomorphism $L$ supported in a
compact subset of $O$ and moving every point by less than
$\varepsilon$ such that $LH$ is affine on a neighbourhood in
$\mathbb R^3$ of each $x\in K$ with $LH(x)\in P$.

## Proof

Choose an open neighbourhood $U$ of $H(K)$ with compact closure
in $O$. Choose a sequence dense in $P$. Make a small postcomposition
in $U$ such that the resulting map $F$ has
[inverse affine near every member of the sequence in $U$](affine-inverse-on-countable-set.md).
Here and below each of three postcompositions may
have displacement less than $\varepsilon/3$. Since the change
preserves $U$, there is a compact neighbourhood $B$ of $F(K)$
inside $U$. Put
$$
 D=\{y\in B\cap P:F^{-1}\text{ is affine on no neighbourhood of }y\}.
$$
This is compact with empty relative interior in $P$.

By [avoidance of a sparse planar set](sparse-plane-avoidance.md)
take a homeomorphism $g$ given by finitely many affine formulas,
supported in a compact subset of $F^{-1}(\operatorname{int}B)$,
with $g(K)$ disjoint from $F^{-1}(D)$. To apply the result use an
affine change of source coordinates taking the segment to the first
axis, applying the same change to the output of $F^{-1}$. The
displacement of $g$ can be made arbitrarily small. The map $F$ is
uniformly continuous since it has compact support. Thus the second
postcomposition $FgF^{-1}$ has the required smallness and is
supported in a compact subset of $O$.

The resulting map is $Fg$. At any contact $Fg(x)\in P$ for
$x\in K$, the point $Fg(x)$ belongs to $B\setminus D$. The affine
formula for $F^{-1}$ near that point has invertible linear part
by injectivity. Hence $F$ is affine near $g(x)$, and $Fg$ is given
near $x$ by finitely many affine formulas. A
[final pair of local translations](affine-plane-contacts.md),
counted together as the third postcomposition, gives the assertion.
$\blacksquare$
