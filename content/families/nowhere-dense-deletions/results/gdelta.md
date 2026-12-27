---
name: 'The $G_\delta$ threshold'
order: 18
status: lean
lean: TopologyByExample.ThinDeletion.gdelta_bound
when: [polish, uncountable]
---
## Statement

Over uncountable Polish $X$, every closed set of $X_\kappa$
is a [$G_\delta$](../../../properties/gdelta-space.md)
if and only if $\mathfrak c\le\kappa$.

## Proof

*At or above the continuum.* All nowhere dense sets of $X$
are allowed by [cardinality](../values/cardinality-c.md).
By the [open difference formula](open-difference.md), every
refined closed set is $K\cup N$ with $K$ originally closed and
$N$ nowhere dense in $X$. The set $K\cup\overline N$, taking
closure in $X$, is originally closed and therefore $G_\delta$
in both topologies. Its excess over $K\cup N$ is contained
in $\overline N$, hence is [refined closed](closed-discrete.md).
Intersecting with the open complement of the excess gives
the desired representation.

*Below the continuum.* Embed Cantor space $C$ as a
[nowhere dense subset](cantor.md) of $X$, and choose a
countable dense subset $D$ of $C$. It is refined closed.
If $D=\bigcap_n (U_n\setminus N_n)$ by the
[open difference formula](open-difference.md), then
$C\cap\bigcap_n U_n$ is dense $G_\delta$ in $C$ in the
original subspace topology. It is uncountable by the Baire
category theorem since each singleton is nowhere dense.
As an uncountable Polish space it has size $\mathfrak c$,
yet it lies in $D\cup\bigcup_n N_n$ of size at most $\lambda$. $\blacksquare$
