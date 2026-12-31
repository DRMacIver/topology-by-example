---
name: Lindelöfness from countable extent and a countable dispersion set
kind: implication
hypotheses: [has-countable-dispersion-set, meta-lindelof, countable-extent]
conclusion: lindelof
status: lean
lean: TopologyByExample.DispersionCovers.lindelof
---
## Statement

Every [meta-Lindelöf](../properties/meta-lindelof.md) space of
[countable extent](../properties/countable-extent.md) with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

Let $D$ be a countable dispersion set and let $C$ be the set of points
whose singletons are closed. Open sets covering $C\cup D$ cover the
whole space. Indeed, if $\overline{\{x\}}$ misses $D$, it is a
connected subset of $X\setminus D$, so $x\in C$. Otherwise any open
set meeting $D\cap\overline{\{x\}}$ contains $x$.

Take a point-countable open refinement $\mathcal V$ of the given
open cover. Choose a maximal set $S\subseteq C$ meeting each member
of $\mathcal V$ in at most one point. Such a set exists by Zorn's
lemma, since unions of chains retain this property. Each point of
$X$ has a neighbourhood meeting $S$ in at most one point. If the
point of $S$ is different from the given point, its closed singleton
can be removed from the neighbourhood. Thus $S$ has no accumulation
point and is countable.

The members of $\mathcal V$ meeting $S\cup D$ form a countable
family. They cover $D$ and by maximality of $S$ they cover $C$.
Choosing a member of the original cover containing each of them gives
a countable subcover. $\blacksquare$
