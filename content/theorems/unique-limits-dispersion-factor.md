---
name: "Compact factorisation under unique sequential limits and countable dispersion"
kind: general
concerns: {properties: [unique-sequential-limits, has-countable-dispersion-set, compact, first-countable, t2, dim-at-most-one]}
status: lean
lean: TopologyByExample.DispersionCompact.factor
---
## Statement

Let $A$ be compact, Hausdorff and [first countable](../properties/first-countable.md).
If $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md),
every continuous $f:A\to X$ factors as $i\circ g$ with $g:A\to K$ continuous,
$K$ compact Hausdorff of [dimension at most one](../properties/dim-at-most-one.md)
and $i:K\to X$ a continuous injection.

## Proof

Identify points of $A$ with equal images and give the resulting set $K$
the quotient topology. The quotient map $g$ is continuous, $K$ is compact,
and the induced injection $i$ is continuous.

The relation
$$
 S=\{(a,b)\in A^2:f(a)=f(b)\}
$$
is closed. Indeed, if $(a_j,b_j)\in S$ tends to $(a,b)$, the sequence
$f(a_j)=f(b_j)$ tends both to $f(a)$ and to $f(b)$, so these are equal.
This suffices since $A^2$ is first countable.

For closed $C\subseteq A$, the set $g^{-1}(g(C))$ is the projection of
the compact set $S\cap(C\times A)$ onto the second coordinate, hence
closed. Thus $g$ is closed. Its fibres are closed since they are
sections of $S$. Two distinct fibres have disjoint open neighbourhoods
in $A$. For each such neighbourhood $U$, the set $K\setminus g(A\setminus U)$
is an open neighbourhood of the corresponding point with preimage in $U$.
This separates the points in $K$.

If $D$ is a countable dispersion set in $X$, then $i^{-1}(D)$ is countable
by injectivity. Each connected subset of its complement has image in
$X\setminus D$, so contains at most one point. Thus $K$ has a countable
dispersion set. Being compact Hausdorff it has
[dimension at most one](sigma-compact-regular-t1-cds-implies-dim-at-most-one.md).
$\blacksquare$
