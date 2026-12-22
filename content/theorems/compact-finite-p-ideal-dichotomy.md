---
name: 'Relatively compact sets from the $P$-ideal dichotomy'
kind: general
concerns:
  properties: [k1-space, lindelof, sigma-relatively-compact]
status: lean
lean: TopologyByExample.CoverGames.compactFinite.sigmaRelative
---
## Statement

An *ideal* on a set $X$ is a family of subsets containing the finite
sets and closed under subsets and finite unions. It is a *$P$-ideal*
if for every sequence $(D_n)$ of its members there is a member $D$
such that each $D_n\setminus D$ is finite.

The *$P$-ideal dichotomy on $X$* says that for every $P$-ideal
$\mathcal I$ on $X$ consisting of countable sets, at least one of
the following holds.

* There is an uncountable $Y\subseteq X$ all of whose countable
  subsets belong to $\mathcal I$.
* There are sets $C_n$ with $X=\bigcup_{n\in\mathbb N} C_n$ such that
  $C_n\cap D$ is finite for every $n$ and every $D\in\mathcal I$.

A subset of a space is *compact-finite* if it meets each compact
subset in a finite set. Let $X$ be a
[compactly coherent](../properties/k1-space.md)
[Lindelöf](../properties/lindelof.md) space. If the $P$-ideal dichotomy
holds on $X$ and the ideal of compact-finite sets is a $P$-ideal,
then $X$ is [σ-relatively compact](../properties/sigma-relatively-compact.md).

## Proof

*Compact-finite sets are locally finite and countable.* Let $D$ be
compact-finite. The *saturation* of a set $K$ is the intersection of
its open supersets. If $K$ is compact, its saturation is compact,
since any finite union of open sets covering $K$ also covers the
saturation.

If $\overline{\{d\}}$ meets $K$, then $d$ belongs to every open
superset of $K$. Thus for compact $K$ only finitely many $d\in D$
have singleton closures meeting $K$. Any union of these closures,
indexed by a subset of $D$, is closed on every compact set and hence
closed by compact coherence.

For each $x\in X$ remove the union of the closures
$\overline{\{d\}}$ with $d\in D$ and $x\notin\overline{\{d\}}$.
The remaining open neighbourhood of $x$ meets $D$ only in the
saturation of $\{x\}$, hence in a finite set. A countable subcover
of these neighbourhoods shows that $D$ is countable.

*Applying the dichotomy.* The compact-finite sets contain all finite
sets and are closed under subsets and finite unions. By hypothesis
they form a $P$-ideal. A set $Y$ as in the first alternative would
itself be compact-finite, since any infinite intersection with a
compact set would contain a countably infinite subset. This contradicts
the countability just proved. Take $C_n$ as in the second alternative.

*Relative compactness.* Suppose an open cover of $X$ has no finite
subfamily covering $C_n$. Take a countable subcover $(U_j)_{j\in\mathbb N}$,
necessarily infinite. Choose $x_j\in C_n\setminus\bigcup_{i\le j}U_i$.
Every compact set is covered by a finite initial segment, so contains
only finitely many terms of this sequence. In particular each point
occurs only finitely often. The range is then an infinite compact-finite
subset of $C_n$, a contradiction. $\blacksquare$
