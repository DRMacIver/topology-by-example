---
name: A dense connected rigid open subspace
status: lean
lean: TopologyByExample.VanMillCubes.exists_rigid_open
order: 4
references:
  - {source: van-mill-2008-rigid-open, locator: 'Theorem 4.1, p. 96', note: 'The proof here uses traces of complementary pieces in place of spheres of different dimensions.'}
---
## Statement

$Y$ has a dense connected [rigid](../../../properties/rigid.md) open
subspace with more than one point.

## Proof

Write $P=(0,1]^{\mathbb N}\subseteq Y$. We shall remove a relatively closed
subset of $Y$ disjoint from $P$ to obtain a subspace $X$. We distinguish
the points of a dense sequence $(x_n)$ in $P$ by arranging that exactly
$n+2$ [traces of complementary pieces](../../../theorems/hilbert-cube-complementary-traces.md)
contain $x_n$, while every other point of $X$ lies in at most one trace.

Choose the sequence so that, for each $n$, all sufficiently large $k$ satisfy
$$
  x_n(6k)=1,\qquad x_n(6k+3)=1/(n+1).
$$
For example, repeat each member of a countable dense subset of $P$ infinitely
often and change the tail after the first $n$ coordinates of the $n$th term.
These changes preserve density since a basic open set restricts only finitely
many coordinates.

Call $e_{m,b}(0)$ the root of the deleted cube $e_{m,b}(Q)$ from the
[definition of $Y$](../index.md). Reserve the cube with indices $(0,0)$
and write $p_*$ for its root. We will need countably many further cubes,
each approximating a prescribed continuous map $Q\to Q$ as closely as
desired. To keep the choices distinct, assign to each request a disjoint
infinite set of positive integers from which to choose $b$. Since
$e_{m,b}$ agrees with $f_m$ on the first $3b$ coordinates, we can take $b$
large enough and then choose $m$ by density.

For each label $a=(n,j)$ with $0\le j<n+2$ choose a deleted cube $C_a$
whose root $p_a$ is close to $p_*$. Approximate the constant map with value
$p_*$ closely enough that every neighbourhood of $p_*$ contains all but
finitely many $p_a$. Choose pairwise disjoint open neighbourhoods $V_a$ of
the roots, missing $p_*$ and shrinking to $p_*$. In a compatible metric,
take radii less than half the distance to the other roots and $p_*$.

Let $T_a=[p_a,x_n]$ be the straight segment. Only its start lies outside
$P$. Every root vanishes at all sufficiently large multiples of
three, so at a point $(1-t)p_a+tx_n$ all sufficiently late coordinates $6k$
equal $t$ and those at $6k+3$ equal $t/(n+1)$. When $t>0$ these coordinates
determine $n$. For $t<1$ the point, $t$ and $n$ determine $p_a$. Thus
different segments can meet only at their common endpoint $x_n$.

For each $a=(n,j)$ choose further deleted cubes $C_{a,k}$ whose embeddings
converge uniformly to
$$
  z\longmapsto (1-z_0)p_a+z_0x_n.
$$
Require their roots $p_{a,k}$ to lie in successively smaller convex basic
open boxes about $p_a$ inside $V_a$, of diameters tending to zero. In each
box join $p_{a,k}$ to $p_a$ by two straight segments as follows. Choose
an unrestricted coordinate, a late multiple of three, at which both roots
vanish. Take an intermediate point of the box which is zero there and
strictly positive everywhere else. Except at the roots, the resulting path
has exactly one zero coordinate. Thus it misses both $P$ and all deleted
cubes except at its ends.

The union $K_a$ of these paths is compact and connected, since they all
contain $p_a$ and shrink to it. The set
$$
  K=\{p_*\}\cup\bigcup_a K_a
$$
is compact since the $V_a$ shrink to $p_*$. Consequently $X=Y\setminus K$
is open in $Y$. It contains the dense convex set $P$, so it is dense,
connected and has more than one point.

Partition $Q\setminus X$ into the pieces
$$
  L_a=K_a\cup C_a\cup\bigcup_k C_{a,k}
$$
and all unused cubes taken singly, including the reserved cube. The pieces
are disjoint by construction. Any two points of $L_a$ belong to a common
compact connected subset, since we need only add at most two cubes to
$K_a$. Uniform convergence of the embeddings gives
$\overline{L_a}=L_a\cup T_a$. Indeed, points of $T_a$ are limits of images
of a fixed argument, and the cubes eventually lie in every neighbourhood
of $T_a$. Thus $L_a$ is relatively closed in $Q\setminus X$ and its trace
on $X$ is $T_a\setminus\{p_a\}$. The unused cubes have empty trace.

The [trace theorem](../../../theorems/hilbert-cube-complementary-traces.md)
now makes the number of pieces whose closures contain a point invariant
under every homeomorphism of $X$. By the segment calculation, $x_n$ is
the unique point with count $n+2$. Every homeomorphism therefore fixes
a dense set pointwise and is the identity. $\blacksquare$
