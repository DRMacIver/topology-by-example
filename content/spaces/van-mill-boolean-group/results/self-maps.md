---
name: Constant maps and translations
status: lean
lean: TopologyByExample.VanMill.classified
order: 80
references:
- {source: van-mill-1983-translations, locator: "Theorem 4.1 under CH"}
- {source: arhangelskii-van-mill-2014-homogeneity, locator: "Theorem 17.3, self-map case without CH"}
---
## Statement

For every countable
$A\subseteq H$, every continuous $f:H\setminus A\to H$ is constant or agrees
with a translation. In particular this holds for self-maps of $H$.

## Proof

By the [countable cover lemma](countable-cover.md), the set of possible
values or displacements in the construction can be taken countable.
Write $S$ for this countable set.
At each point, $f$ agrees with one of the maps $x\mapsto a$ or $x\mapsto x+a$
for $a\in S$. For each such map take the closure in $G$ of its agreement set.
By continuity this adds no points of the domain to that set. Two distinct
candidate maps agree at most once.

Every uncountable $G_\delta$ subset of $G$ contains an uncountable compact
set by the perfect set theorem, so it meets $H$ in continuum many points.
Thus each pairwise overlap of the closures is countable, since it meets $H$
only in $A$ and at most one other point. The complement of their union is
also countable, being a $G_\delta$ set meeting $H$ only in $A$.

Let $D$ be the union of these exceptional sets. Take all horizontal and
vertical lines missing $D$. Their union is dense, since each projection of
$D$ is countable, and path connected, since lines of opposite directions
intersect. Along any path in this union the closed sets pull back to a
countable disjoint closed cover of $[0,1]$. By
[Sierpiński’s theorem](../../../theorems/sierpinski-theorem.md) just one
member meets the path. Hence a single closure contains the dense union
and therefore all of $G$. Its map agrees with $f$ throughout the domain. $\blacksquare$
