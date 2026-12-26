---
name: 'Metrizability of normal σ-discrete collectionwise Hausdorff Moore spaces'
kind: general
status: lean
lean: TopologyByExample.ColumnSequences.metrizable_of_normal_sigma_discrete
---
## Statement

A [normal](../properties/normal.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[Moore space](../properties/moore-space.md) that is a countable
union of discrete subspaces is metrizable.

## Proof

*Refining the cover.* Let $D$ be a discrete subspace and fix a
development $(\mathcal U_k)$. Put
$$
F_k=\{x\in D:\operatorname{St}(x,\mathcal U_k)\cap D=\{x\}\}.
$$
The $F_k$ cover $D$, since each point has a neighbourhood isolating
it in $D$ and some star lies inside that neighbourhood. Every member
of $\mathcal U_k$ meets $F_k$ in at most one point. Thus if $y\notin F_k$,
take a member containing $y$ and remove its possible point of $F_k$.
This still gives an open neighbourhood of $y$ since the space is $T_1$.
Hence $F_k$ is closed as well as discrete. Applying this to each
subspace in the original countable cover yields a countable cover by
closed discrete sets.

*Expanding each piece.* For a closed discrete piece $F$ choose
pairwise disjoint open sets $U_x$ about $x\in F$. By normality there
is an open set $W$ with
$$
F\subseteq W\subseteq\overline W\subseteq\bigcup_{x\in F}U_x.
$$
The sets $U_x\cap W$ form a locally finite expansion. Outside
$\overline W$ a neighbourhood misses all of them, and a point of
$\overline W$ lies in one $U_x$, which meets only its own expansion.

A Moore space is regular Hausdorff and first countable, so the
[metrization theorem for locally finite expansions](metrizable-locally-finite-expansions.md)
applies. $\blacksquare$
