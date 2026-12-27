---
name: 'The Anderson–Kadec theorem for Fréchet spaces'
order: 37
status: lean
lean: TopologyByExample.Banach.frechet_homeomorph_realPower
---
## Statement

Every infinite-dimensional separable real Fréchet space $X$ is
homeomorphic to $\mathbb R^{\mathbb N}$. Here a *Fréchet space* is a
[completely metrizable](../../../properties/completely-metrizable.md)
topological vector space with a base of convex neighbourhoods of zero.

## Proof

We express the topology by maps $p_n$ into Banach spaces $E_n$.
If those spaces are all finite-dimensional, linear coordinates suffice.
Otherwise we approximate the maps between successive spaces by
homeomorphisms.

*The coordinate spaces.* At zero take a decreasing countable base of
open symmetric convex sets $V_n$, by taking interiors and intersecting
with negatives and with preceding sets. Their gauges
$q_n(x)=\inf\{t>0:x\in tV_n\}$ are increasing seminorms. Indeed each
$V_n$ absorbs every vector by continuity of scalar multiplication.
Symmetry and rescaling give absolute homogeneity, and convexity gives
subadditivity by combining $x/s,y/t\in V_n$ with weights $s/(s+t),t/(s+t)$.
As in the [convex body construction](convex-bodies.md), $V_n=\{q_n<1\}$,
so subadditivity and scaling give continuity.

Let $E_n$ be the completion of the normed quotient by $\{q_n=0\}$ and
$p_n:X\to E_n$ its natural map, with $\lVert p_n x\rVert=q_n(x)$.
The maps have dense range, so each $E_n$ is separable. Together they
embed $X$ as an additive subgroup of $\prod_n E_n$, since the $V_n$
give the topology at zero and $X$ is Hausdorff. The inequalities
$q_n\le q_{n+1}$ give continuous linear maps $T_n:E_{n+1}\to E_n$
of norm at most $1$ with $T_np_{n+1}=p_n$, by extension from the
dense quotient. In particular the $T_n$ have dense range.

*Closedness.* In any such embedding the image $S$ of $X$ is closed.
Indeed its closure $M$ is a complete metric group for the sum of the
coordinate distances truncated at $1$ with weights $2^{-n}$.
The triangle inequality holds term by term, the coordinates separate
points, and the summable tail gives the product topology and convergence
of every Cauchy sequence to its coordinatewise limit.
Now $S$ is a [dense $G_\delta$ in $M$](../../../theorems/completely-metrizable-subspace-g-delta.md).
For $y\in M$, $y+S$ is also a dense $G_\delta$, so it meets $S$ by
the [Baire category theorem](../../../theorems/completely-metrizable-implies-baire.md).
Thus $y\in S$.

*Finite-dimensional coordinates.* If all $E_n$ are finite-dimensional,
take real coordinates in each. In this countable list of functionals on
$X$, keep each one independent of its predecessors. The retained list
still induces the topology, since every discarded coordinate is a
linear combination of retained ones. It is infinite because $X$ is
infinite-dimensional and the coordinates separate points. Every finite
projection is onto by independence, so the image is dense in
$\mathbb R^{\mathbb N}$, and closed by the preceding argument.

*An infinite-dimensional coordinate.* From the first infinite-dimensional
$E_n$ onwards every stage has infinite dimension, since finite-dimensional
images are closed. Discard the preceding stages and renumber from zero.
Choose homeomorphisms $e_n:E_n\to E_0$ starting with the identity.
Given $e_n$, approximate $T_n$ by a homeomorphism $a_n:E_{n+1}\to E_n$
so that for all $v\in E_{n+1}$,
$$
\lVert a_n v-T_n v\rVert<2^{-n},\qquad
\lVert e_n(a_n v)-e_n(T_n v)\rVert<2^{-n}.
$$
This is possible by the
[dense linear map theorem](../../../theorems/dense-linear-near-homeomorphism.md),
since both conditions together prescribe an open neighbourhood of the
diagonal in $E_n^2$. Put $e_{n+1}=e_n\circ a_n$.

The second estimate gives uniform convergence of $e_n p_n$ to a
continuous map $f:X\to E_0$. Its image is dense since every $e_n p_n$
has dense image. Fix $k$. The maps
$T_k\cdots T_{n-1}e_n^{-1}:E_0\to E_k$ for $n\ge k$ also converge
uniformly, to a continuous $g_k$. Indeed the first estimate bounds
successive differences by $2^{-n}$ because the earlier $T_i$ do not
increase distances. Evaluating at $e_n p_n x$ gives $p_k x$ at every
stage, so $g_k(f(x))=p_k x$ by uniform convergence and continuity.

The product map $g=(g_k)_k$ therefore maps the dense set $f(X)$ into the
closed copy of $X$, hence all of $E_0$ into that copy. Regarded as a map
into $X$, it satisfies $gf=1_X$ and $fg=1_{E_0}$, the latter by density.
Thus $X$ is homeomorphic to $E_0$, which is
[homeomorphic to the countable power of the line](banach-spaces.md).
$\blacksquare$
