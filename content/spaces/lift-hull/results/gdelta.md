---
name: Nonempty Gδ sets are uncountable
order: 16
status: lean
lean: TopologyByExample.LiftHull.not_countable_of_isGδ
---
## Statement

Every nonempty $G_\delta$ set in the ultrafilter lift space is uncountable.

## Proof

Fix a point $x$ of a countable intersection of open sets.
Each of these sets contains a basic neighbourhood of $x$.
At height $h(x)$ this neighbourhood omits only countably many
leaves. Indeed a leaf in a generator hull already belongs to the
countable generator, and only finitely many hulls and points are
excluded. Thus the intersection contains the leaves of this height
for all but countably many real tags. $\blacksquare$
