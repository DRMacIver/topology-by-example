---
name: 'Analytic topologies on countable subspaces give the full transversal dichotomy'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy, countably-infinite]
  spaces: [cantor-set, coarse-star-branch-space]
status: lean
lean: TopologyByExample.Alpha.full_of_analytic_subspaces
---
## Statement

Suppose that for every injection $f\colon\mathbb N\to X$ the family
$$
 \mathcal O_f=\{f^{-1}(U)\mid U\text{ is open in }X\}
$$
is [analytic](../glossary/analytic-and-projective-sets.md) in
[Cantor space](../spaces/cantor-set/index.md), using characteristic
functions as codes. Then $X$ satisfies the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md).

## Proof

Fix $x\in X$. For each injection $f$ whose range contains $x$,
the [projection argument for open sets](transversal-analytic-open-codes.md)
shows that the family
$$
 \{I\subseteq\mathbb N\mid f[I]\text{ misses some neighbourhood of }x\}
$$
is analytic. Indeed, one index $k$ with $f(k)=x$ suffices to
recognise open neighbourhoods of $x$ among the codes. Apply the
[analytic test on countable subsets](transversal-analytic-supports.md)
at $x$. This works at every point. $\blacksquare$

## Checking the hypothesis

It suffices to use one bijective enumeration of each
[countably infinite](../properties/countably-infinite.md) subspace
$D$ of $X$. Its open sets are precisely the traces of open sets
of $X$, so their codes are $\mathcal O_f$ when $f$ enumerates $D$.
In fact, if $g\colon\mathbb N\to X$ has range contained in $D$,
choose $r\colon\mathbb N\to\mathbb N$ with $g=f\circ r$. Then
$$
 \mathcal O_g=\{r^{-1}(J)\mid J\in\mathcal O_f\}.
$$
The map $J\mapsto r^{-1}(J)$ is continuous on Cantor space since
each output coordinate reads a single input coordinate. Composing
a continuous parametrisation of $\mathcal O_f$ with this map
proves analyticity of $\mathcal O_g$. In particular the choice of
enumeration of $D$ is immaterial. $\blacksquare$

## An example with failure of the partial dichotomy

In the [coarser space of stars and branches](../spaces/coarse-star-branch-space/index.md)
the family $\mathcal O_f$ is
[$F_\sigma$ for every $f$](../spaces/coarse-star-branch-space/results/open-codes.md).
It is therefore [Borel](../glossary/g-delta-and-f-sigma-sets.md),
hence [analytic](../glossary/analytic-and-projective-sets.md).
This gives the full dichotomy. The family of all stars
[witnesses failure of the partial transversal dichotomy](../spaces/coarse-star-branch-space/partial-transversal-dichotomy.md).
$\blacksquare$

## Stronger conclusions

The analytic hypothesis above already gives
[cofinite capture on every row](transversal-analytic-subspaces-all-rows.md).
If each countable subspace is also
[Fréchet–Urysohn](../properties/frechet-urysohn.md), then
[the partial dichotomy follows as well](transversal-analytic-frechet-subspaces.md).
If its first alternative fails,
[finite deletions suffice to witness the second](transversal-thinning-on-supports.md).
