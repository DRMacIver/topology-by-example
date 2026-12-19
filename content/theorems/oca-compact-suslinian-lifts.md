---
name: 'Under $\mathsf{OCA}$, compact second-countable sets meet the nondegenerate Suslinian fibres'
kind: general
status: lean
axioms: [oca]
lean: TopologyByExample.Crossing.compact_lifts_of_suslinian
concerns:
  properties: [compact, t2, locally-connected, perfectly-normal, second-countable, metrizable]
---
## Statement

Assume the [Open Coloring Axiom](../axioms/oca.md). Let $X$ be a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md),
[locally connected](../properties/locally-connected.md),
[perfectly normal](../properties/perfectly-normal.md) space.
Let $q:X\to Z$ be continuous with $Z$ compact metric and every
nonempty fibre connected. Suppose in each fibre every disjoint
family of nondegenerate subcontinua is countable. Then there is
a countable family of compact [second-countable](../properties/second-countable.md)
subsets of $X$ whose union meets every fibre containing two or more points.

## Proof

Every open subspace of $X$ is a countable union of compact sets,
so $X$ is hereditarily Lindelöf and has countable spread.
The [three closed sets argument](oca-trivial-fibres.md) covers
the indices of the nondegenerate fibres by countably many overlaps
$q[A]\cap q[B]$ with $A$ and $B$ closed and disjoint.

For each overlap choose $h:X\to[0,1]$ continuous with values $0$
on $A$ and $1$ on $B$. Refine $(q,h)$ by a
[monotone projection](perfect-compact-monotone-projection.md)
$r$, saturating inverse images of a countable base. The union
$N$ of nondegenerate $r$-fibres is an $F_\sigma$ by the same
three closed sets argument. Its image $D=(q,h)[N]$ is also
an $F_\sigma$ by compactness. Each vertical section of $D$ is
countable. Distinct heights in that section give disjoint
nondegenerate $r$-fibres inside the same $q$-fibre.

The complement of $D$ has dense vertical sections. Choose a
[compact subset projecting onto $Z$](compact-dense-sections.md)
in this complement. Its inverse image under $(q,h)$ is compact
and embeds by $r$ since all the relevant $r$-fibres are singletons.
It meets every fibre over the overlap since $h$ takes all values
in $[0,1]$ on such a fibre. $\blacksquare$
