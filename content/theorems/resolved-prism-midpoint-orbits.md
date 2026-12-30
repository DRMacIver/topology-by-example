---
name: 'Singleton components of the non-second-countable locus agree in the prism and its midpoint section'
kind: general
concerns:
  properties: [finitely-many-orbits, locally-second-countable, connected]
status: lean
lean: TopologyByExample.LuzinResolution.Midpoint.restriction_val
---
## Statement

Suppose $E$ is a set of [Luzin sites](luzin-resolution-sites.md)
contained in an open $U\subseteq(-1,1)$ such that each nonempty open
subset of $U$ meets $E$ in uncountably many points.

For a space $X$, let $L(X)$ be the points without a second
countable neighbourhood. Let $S(X)$ consist of the points whose
connected component in $L(X)$ is a singleton. The inclusion of
the [midpoint section](resolved-prism-midpoint-section.md)
$M_E$ into $X_E$ restricts to a homeomorphism
$S(M_E)\to S(X_E)$.

## Proof

The locus $L(X_E)$ is the part of the
[axis over $\overline U$](resolved-prism-local-countability-locus.md),
and $L(M_E)$ is [its trace](resolved-prism-transversal-locus.md).
Every point of $S(X_E)$ has a singleton fibre, since the whole
fibre is [connected](resolved-prism-axis.md) and contained in
$L(X_E)$. Thus it lies in $M_E$, where its component remains a
singleton.

Conversely let $p\in S(M_E)$. Any interval in $\overline U$
through $t(p)$ lifts to a
[connected subset of the midpoint axis](resolved-prism-midpoint-line.md)
through $p$ and hence must be a singleton. In particular
$t(p)\notin E$, since every site lies inside $U$.
A connected subset of $L(X_E)$ containing $p$ projects to
such an interval. Its projection consists just of $t(p)$,
and the fibre at this ordinary position contains only $p$.
Thus $p\in S(X_E)$. Both subspaces carry the same topology
inherited from $X_E$. $\blacksquare$
