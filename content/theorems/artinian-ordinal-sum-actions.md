---
name: Homeomorphism groups of ordinal sums of Artinian spaces
kind: general
concerns:
  properties: [artinian, rigid, finite-homeomorphism-group, countable-homeomorphism-group,
    abelian-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.ArtinianEnds.End.actions
---
## Statement

Let $Z$ and $T$ be [Artinian spaces](../properties/artinian.md).
On their disjoint union take as open sets the opens of $Z$ and
the unions of $Z$ with opens of $T$. Then the homeomorphism
group of this space is the direct product of the homeomorphism
groups of $Z$ and $T$.

## Proof

Order points by $x\le y$ when $y\in\overline{\{x\}}$.
Every point of $Z$ is strictly below every point of $T$.
The union is Artinian, since a descending sequence of opens
stabilises separately on each summand.

A homeomorphism cannot move a point strictly down in this order.
Iterating would give a strictly decreasing sequence of points
and hence a strictly decreasing sequence of their smallest open
neighbourhoods, which exist by the
[Alexandrov property](artinian-implies-alexandrov.md).
Applying this to the inverse also rules out moving a point
strictly up.

Thus every homeomorphism preserves both summands. Conversely
any pair of homeomorphisms acts on the two summands independently,
preserving the indicated open sets in both directions. The
correspondence respects composition. $\blacksquare$
