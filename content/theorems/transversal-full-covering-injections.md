---
name: 'The full transversal dichotomy on two covering sets'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.fullAt_iff_binary
---
## Statement

Fix points $x\in X$, $y\in Y$ and $z\in Z$. Let $f\colon X\to Z$
and $g\colon Y\to Z$ be injections with $f[X]\cup g[Y]=Z$.
Write $A\to x$ if every neighbourhood of $x$ misses only finitely
many points of $A$, allowing finite sets. Assume that for all
$A\subseteq X$ and $B\subseteq Y$,
$$
 f[A]\to z\ \Longleftrightarrow\ A\to x,
 \qquad
 g[B]\to z\ \Longleftrightarrow\ B\to y.
$$
The [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds at $z$ if and only if it holds at both $x$ and $y$.
The images may overlap, and the hypotheses allow $f(x)$ and $g(y)$
to differ from $z$.

## Proof

*From $x$ and $y$ to $z$.* Let $(S_n)$ be pairwise disjoint countably
infinite sets converging to $z$. Suppose every choice of infinite
subsets $T_n\subseteq S_n$ admits a full transversal converging to
$z$. This remains true on every infinite subsequence. Leave the
omitted rows unchanged and restrict the resulting transversal to
the retained indices.

We first find $A\to x$ such that
$$
 f^{-1}(S_n)\setminus A\ \text{is finite}
$$
for all $n$ in some infinite set $I$. Each inverse image converges
to $x$ because its image is a subset of $S_n$. If infinitely many
inverse images are finite, use those indices and $A=\emptyset$.

Otherwise list the infinite inverse images in order of their indices.
They are pairwise disjoint and countably infinite. Map an arbitrary
thinning of them forward by $f$. Full selection on this subsequence
gives one point of each image with the chosen set converging to $z$.
Pull the points back along $f$. They give a full transversal converging
to $x$. The dichotomy at $x$ now supplies $A$ and $I$.

Apply the same argument to $(S_n)_{n\in I}$ using $g$ and the
dichotomy at $y$. Obtain $B\to y$ and an infinite $J\subseteq I$
such that $g^{-1}(S_n)\setminus B$ is finite for $n\in J$.
The set $f[A]\cup g[B]$ converges to $z$. For $n\in J$ the points
of $S_n$ it misses lie in the union of the images of the two finite
remainders, since the images of $f$ and $g$ cover $Z$. This gives
the required cofinite intersections.

*From $z$ to $x$ and $y$.* Take disjoint rows at $x$ admitting a
convergent full transversal after every thinning. Their images under
$f$ have the same property at $z$, since a thinning of the images
pulls back to a thinning of the original family and the selected
points map forward. Apply the dichotomy at $z$ and intersect the
resulting convergent set with $f[X]$. Its inverse image converges to
$x$ and contains all but finitely many points of infinitely many
original rows.
Using $g$ in place of $f$ proves the assertion at $y$.
$\blacksquare$
