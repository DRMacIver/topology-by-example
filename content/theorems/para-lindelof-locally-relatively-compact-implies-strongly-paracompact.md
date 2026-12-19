---
name: Locally relatively compact para-Lindelöf spaces are strongly paracompact
kind: implication
hypotheses: [locally-relatively-compact, para-lindelof]
conclusion: strongly-paracompact
status: lean
lean: TopologyByExample.LocalCompactStars.stronglyParacompactSpace
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md)
[para-Lindelöf](../properties/para-lindelof.md) space is
[strongly paracompact](../properties/strongly-paracompact.md).

## Proof

Take a locally countable open refinement $\mathcal V$ of a cover by
open sets with compact closure. Discard any empty members. Each
$V\in\mathcal V$ has compact closure, since it is contained in a member
of the original cover. Finitely many neighbourhoods, each meeting at
most countably many members of $\mathcal V$, cover $\overline V$.
Thus $V$ meets at most countably many other members of $\mathcal V$.

Join intersecting members of $\mathcal V$ by edges. From any vertex
one can reach only countably many vertices in any finite number of
steps. Thus each component of the graph is countable. The unions of
the members in each component form a partition into open sets. Each
part is also closed, so it contains the closures of all its members.
Consequently it is $\sigma$-compact and hence Lindelöf.

A closed subspace inherits local relative compactness by intersecting
closed compact neighbourhoods with the subspace. Each part is therefore
[strongly paracompact](lindelof-locally-relatively-compact-implies-strongly-paracompact.md).
Given any open cover, take a star-finite open refinement of its restriction
to each part. The combined refinement is open since the parts are open,
and star-finite since distinct parts are disjoint. $\blacksquare$
