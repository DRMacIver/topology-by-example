---
name: 'Cantor sets in every open part of a residual set'
kind: general
concerns: {properties: [polish, baire]}
status: lean
lean: TopologyByExample.exists_cantor_subset_of_mem_residual
---
## Statement

Let $X$ be a Polish space without isolated points. If $S$ is residual
in $X$, then every nonempty open set $U$ contains a closed copy of
Cantor space lying in $S$.

## Proof

Choose a dense $G_\delta$ set $D\subseteq S$ using the
[Baire category theorem](completely-metrizable-implies-baire.md).
The subspace $D\cap U$ is [Polish](g-delta-completely-metrizable.md) because it is a $G_\delta$ in $X$.
It is uncountable. Otherwise intersect $D$ with the complements of
all the singletons in $D\cap U$. These complements are dense open
and Baire's theorem would give a point of the intersection in $U$.

The [perfect set theorem](uncountable-borel-contains-cantor.md) gives a continuous
injection of $\{0,1\}^{\mathbb N}$ into $D\cap U$. Its composite with
the inclusion into $X$ is a closed embedding by compactness and the
Hausdorff property. $\blacksquare$
