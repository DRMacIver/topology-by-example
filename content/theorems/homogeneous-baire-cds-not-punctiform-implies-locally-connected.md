---
name: Local connectedness in homogeneous Baire spaces with a countable dispersion set
kind: implication
hypotheses:
- t2
- regular
- second-countable
- baire
- homogeneous
- has-countable-dispersion-set
- ~punctiform
conclusion: locally-connected
status: lean
lean: TopologyByExample.PolishSpaces.locallyConnected_of_homogeneous_cds_not_punctiform
---
## Statement

Let $X$ be a [homogeneous](../properties/homogeneous.md),
[second-countable](../properties/second-countable.md),
[regular](../properties/regular.md) [Hausdorff](../properties/t2.md)
[Baire space](../properties/baire.md) with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is not [punctiform](../properties/punctiform.md), then $X$ is
[locally connected](../properties/locally-connected.md).

## Proof

By homogeneity, every point $x$ lies on a nondegenerate compact connected
set $K$. Every open neighbourhood $V$ of $x$ contains a nondegenerate
connected subset through $x$. Indeed, if $K$ is not contained in $V$,
choose an open neighbourhood $W$ of $K\setminus V$ whose closure misses
$x$. By boundary bumping, the component of $x$ in $K\setminus W$ meets
$\overline W$, so contains another point.

Fix a countable base $\mathcal B$ and a countable dispersion set $D$.
For each $V\in\mathcal B$ and $d\in D\cap V$, let $F_{V,d}$ be the
closure of the component of $d$ in $V$. These closed connected sets
have nowhere dense boundaries. By the Baire property some $x$ avoids
all these boundaries.

Given any neighbourhood $U$ of this $x$, choose $V\in\mathcal B$ with
$x\in V$ and $\overline V\subseteq U$. The nondegenerate connected subset
through $x$ in $V$ must meet $D$, say at $d$. Thus $x\in F_{V,d}$,
so $x$ belongs to its interior. This gives a connected neighbourhood
of $x$ inside $U$. Homogeneity transports such a neighbourhood basis
to every point. $\blacksquare$
