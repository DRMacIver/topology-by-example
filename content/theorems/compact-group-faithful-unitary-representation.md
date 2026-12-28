---
name: Faithful representations of finite-dimensional locally connected compact groups
kind: general
status: lean
lean: TopologyByExample.CompactGroup.faithful_model
concerns:
  properties: [compact, t2, locally-connected, finite-dimensional, admits-topological-group-structure]
---
## Statement

Let $G$ be a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
topological group. If $G$ is [locally connected](../properties/locally-connected.md)
and [finite-dimensional](../properties/finite-dimensional.md), then for some
$n$ there is an injective continuous homomorphism $G\to U(n)$.

## Proof

Call the kernel of a continuous homomorphism $G\to U(n)$ a *unitary kernel*.
Finite intersections of unitary kernels are unitary kernels, by taking direct
sums of representations. We find a totally disconnected unitary kernel $K$
and then show that its identity is isolated.

*Finite dimension gives $K$.* Begin with the trivial representation. If
the current kernel is not totally disconnected,
[choose an arc in it and a representation injective on that arc](compact-group-arc-in-subgroup.md).
Intersect the current kernel with the kernel of this representation and repeat.
After $m$ choices, multiplying the arcs in order gives a continuous injection
$[0,1]^m\to G$. Indeed the first representation chosen to distinguish
an arc recovers the first factor since every subsequent factor lies in
its kernel. Cancel that factor and continue. Compactness makes this a
closed embedding. The covering dimension of a closed subspace of $G$ is at
most that of $G$, while the cube has dimension $m$. Thus the process stops.

*Each unitary representation has finite image on $K$.*
Only the trivial subgroup of $U(n)$ lies in the open operator norm ball
of radius one about the identity. A nonidentity unitary matrix has an
eigenvalue $z\ne1$, and some positive power of $z$ has nonpositive real part.
Given a representation $\rho$, take a clopen neighbourhood $W$ of $1$
in $K$ mapped inside this ball. Such a neighbourhood exists since the
compact Hausdorff space $K$ is
[zero-dimensional](t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional.md).
The stabilizer $\{x\in K:xW=W\}$ lies in $W$ and is open. Indeed,
compactness of $W$ gives a symmetric neighbourhood $B$ of $1$ in $K$
with $BW\subseteq W$, so every $x\in B$ stabilizes $W$.
Thus $\rho$ is trivial on an open subgroup of $K$, which has finite index.

*The identity is isolated in $K$.* Write $q:G\to G/K$ for the quotient.
Its target is a compact matrix group, hence a Lie group by the closed
subgroup theorem. On some neighbourhood of its identity the exponential
has a continuous local inverse $\log$ with $\log(1)=0$. Take a connected
open neighbourhood $V$ of $1$ in $G$ mapped by $q$ into this neighbourhood.

For every unitary kernel $N$, the natural homomorphism
$$
p:G/(K\cap N)\longrightarrow G/K
$$
is a covering. Indeed its kernel $K/(K\cap N)$ is finite by the preceding
step. For a quotient by a finite subgroup, any small enough identity
neighbourhood has disjoint translates by the subgroup, giving evenly
covered neighbourhoods.

The exponential of $G/K$ lifts through $p$ to a map $F$ taking $0$ to $1$,
since its domain is a real vector space. The map $F\circ\log\circ q$ on $V$
and the natural projection to $G/(K\cap N)$ both lift $q|_V$ and agree at
$1$. By connectedness they coincide, so $V\cap K\subseteq N$.
As [unitary representations separate points](compact-group-unitary-representations-separate.md),
$V\cap K=\{1\}$.

*Faithfulness.* The discrete compact group $K$ is finite. For each
$k\in K\setminus\{1\}$ choose a representation whose kernel misses $k$.
Their direct sum with the representation having kernel $K$
is faithful. $\blacksquare$
