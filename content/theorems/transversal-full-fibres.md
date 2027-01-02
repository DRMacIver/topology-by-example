---
name: A fibre multiplicity test for the full transversal dichotomy
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.fullAt_iff_fibres
---
## Statement

Suppose $f:X\to Y$ [induces the topology](transversal-row-lift.md)
of $X$. Fix $x\in X$ and put $y=f(x)$. The
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
at $x$ is equivalent to the following test at $y$.

Take any sequence $(T_i)_{i\in\mathbb N}$ of countably infinite sets
converging to $y$. Allow the rows to overlap subject to
$$
 |\{i:z\in T_i\}|\le |f^{-1}\{z\}|\qquad(z\in Y).
$$
Suppose that for every choice of infinite subsets $U_i\subseteq T_i$
some set converging to $y$ meets every $U_i$. Then there is a set
$A$ converging to $y$ with $T_i\setminus A$ finite for infinitely
many $i$.

## Proof

*From the dichotomy to the test.* Assign a distinct point of the
fibre over $z$ to each occurrence of $z$. This gives disjoint rows
$S_i$ with $f:S_i\to T_i$ bijective. Each $S_i$ converges to $x$.
Indeed, every neighbourhood of $x$ contains the preimage of a
neighbourhood of $y$, and $f$ is injective on $S_i$.

Given a thinning of the $S_i$, its images are infinite. Choose
pairwise disjoint infinite subsets $U_i$ of these images by visiting
each row infinitely often, each time choosing a point distinct from
all earlier choices. Apply the hypothesis of the test and choose one
point in each $U_i$ from the converging set it supplies. These points
are distinct, so lifting each to the corresponding thinned row gives
a full transversal on which $f$ is injective. As for the rows, this
ensures convergence to $x$.

The dichotomy gives a set $B$ converging to $x$ with $S_i\setminus B$
finite for infinitely many $i$. Its image converges to $y$ by
continuity, and $T_i\setminus f[B]\subseteq f[S_i\setminus B]$.

*From the test to the dichotomy.* Let $(S_i)$ be disjoint countably
infinite sets converging to $x$. Suppose every thinning has a full
transversal converging to $x$. If infinitely many images are finite,
the [lifting lemma](transversal-row-lift.md) with $A=\emptyset$
already gives the first alternative of the dichotomy.

Otherwise take the indices $i$ with infinite images in increasing
order and put $T_i=f[S_i]$ for these $i$. The $T_i$ converge to $y$.
For each $z$, the rows projecting onto $z$ meet its fibre in disjoint
nonempty sets, giving the multiplicity bound.

For any thinning $U_i\subseteq T_i$ take $S_i\cap f^{-1}(U_i)$ on
the corresponding indices and keep the omitted rows unchanged.
Each intersection maps onto $U_i$, so it is infinite. The image of a
converging full transversal of this thinning converges to $y$ and
meets every $U_i$. The test now supplies a set $A$ converging to $y$
with $T_i\setminus A$ finite for infinitely many $i$. The lifting
lemma gives a set converging to $x$ and containing all but finitely
many points of each of the corresponding $S_i$. $\blacksquare$
