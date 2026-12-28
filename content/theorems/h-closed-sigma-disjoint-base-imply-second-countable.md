---
name: 'Counting disjoint basic opens by finite covers of closures'
kind: implication
hypotheses: [h-closed, sigma-disjoint-base]
conclusion: second-countable
status: lean
lean: TopologyByExample.BasisMultiplicity.secondCountable_of_hClosed
---
## Statement

An [H-closed](../properties/h-closed.md) space with a
[σ-disjoint base](../properties/sigma-disjoint-base.md) is
[second countable](../properties/second-countable.md).

## Proof

Fix such a base $\mathcal B$. For any open $S$ and any $n$, consider
families of at most $n$ basic sets whose closures cover $S$. A member
is indispensable if its closure covers a point of $S$ missed by all
the other closures. We show by induction on $n$ that only countably
many basic sets can be indispensable in such families.

The assertion is immediate if $n=0$ or $S$ is empty. Otherwise extend
$S$ and all dense open sets to an ultrafilter. This is possible since
every finite intersection of dense open sets is dense. The ultrafilter
contains at most one member of each disjoint family, so only countably
many basic sets belong to it. For any of the finite covers by closures,
the ultrafilter contains some $\overline V$ in the cover. It also
contains $V$, since the complement of the boundary of $V$ is dense
and open. Delete $V$ and apply the induction hypothesis on
$S\setminus\overline V$. Every other indispensable member remains
indispensable there. Taking the union over the countably many choices
of $V$ proves the assertion.

Each nonempty basic set $U$ contains a point $p$. By Hausdorffness,
$U$ together with the basic sets whose closures miss $p$ covers the
space. H-closedness gives a finite subfamily whose closures cover.
The point $p$ makes $U$ indispensable. Taking the union over all $n$
now shows that the base is countable. $\blacksquare$
