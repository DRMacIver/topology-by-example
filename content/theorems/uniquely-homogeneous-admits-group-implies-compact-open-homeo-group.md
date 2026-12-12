---
name: Compact-open topology on a sharply transitive group of translations
kind: implication
hypotheses: [uniquely-homogeneous, admits-topological-group-structure]
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.compactOpenHomeoGroup_of_unique_group
---
## Statement

If a [uniquely homogeneous](../properties/uniquely-homogeneous.md) space
$X$ [admits a topological group structure](../properties/admits-topological-group-structure.md),
then its [homeomorphism group is a topological group in the compact-open topology](../properties/compact-open-homeo-group.md).

## Proof

Fix such a group structure with identity $e$. A homeomorphism $f$ of $X$
agrees with left translation by $f(e)$ at $e$, so unique homogeneity
forces the two maps to agree everywhere.

The map sending a group element to its left translation is continuous.
Indeed, if $aK$ lies in an open set $U$ for some compact $K$, continuity
of multiplication gives a product neighbourhood of each $(a,x)$ with
$x\in K$ mapping into $U$. A finite subcover of $K$ gives a neighbourhood
$V$ of $a$ with $VK\subseteq U$. The inverse map is evaluation at $e$,
which is continuous since a singleton is compact. This identifies the
two groups by a homeomorphism and a group isomorphism. $\blacksquare$
