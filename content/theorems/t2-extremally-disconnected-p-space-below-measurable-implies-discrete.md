---
name: 'Extremally disconnected Hausdorff $P$-spaces below measurable cardinals'
kind: implication
hypotheses: [t2, extremally-disconnected, p-space, below-measurable]
conclusion: discrete
status: lean
lean: TopologyByExample.PiReal4.extremal_discrete
cross_ids:
  pi-base: [T000691]
---
## Statement

Every extremally disconnected Hausdorff $P$-space of cardinality
below every measurable cardinal is discrete.

## Proof

Suppose $x$ is nonisolated. Choose a maximal disjoint family of
nonempty open sets whose closures miss $x$. Its union is dense,
since every nonempty open set contains a point other than $x$ and
hence an open subset whose closure misses $x$.

Take an ultrafilter converging to $x$ and containing the union, and
map it to the family by assigning to each point of the union its
unique member. Each subfamily in the image ultrafilter has union
whose closure contains $x$. These closures are open by extremal
disconnectedness. Countably many such closures have intersection a
neighbourhood of $x$, so it meets some member of the original family.
That member must belong to all the subfamilies, by disjointness.

Thus every countable collection in the image ultrafilter has nonempty
intersection, which makes the ultrafilter countably complete. The
family injects into the space by choosing a point in each member, so
the image ultrafilter is principal. Its distinguished member would
have $x$ in its closure, a contradiction.
$\blacksquare$
