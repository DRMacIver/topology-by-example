---
name: Collectionwise normal submetacompact spaces are paracompact
kind: implication
hypotheses: [submetacompact, collectionwise-normal]
conclusion: paracompact
status: lean
lean: TopologyByExample.FiniteOrderRefinements.paracompact
---
## Statement

Every [collectionwise normal](../properties/collectionwise-normal.md)
[submetacompact](../properties/submetacompact.md) space is
[paracompact](../properties/paracompact.md).

## Proof

We adapt the [Michael–Nagami argument](metacompact-collectionwise-normal-regular-implies-paracompact.md).
Given an open cover, choose a sequence of open covers refining it such
that every point has finite order in at least one of them. We will
construct a locally finite family for every choice of a cover in this
sequence and a finite bound on the order.

**One cover and one bound.** Fix a cover $\mathcal V$ from the sequence.
Write $M(x)=\{V\in\mathcal V:x\in V\}$. We construct by induction a
locally finite family of open sets refining $\mathcal V$ and covering
every point with $|M(x)|\le n$. For $n=0$ take the empty family.

Let $O$ be the union of the family constructed for $n$. For each
$(n+1)$-element subfamily $s$ of $\mathcal V$ put
$$F_s=\{x\notin O:M(x)\subseteq s\}.$$
This set is closed since its complement is $O$ together with all the
members of $\mathcal V$ outside $s$. On $F_s$ we have $M(x)=s$.

The family $(F_s)$ is discrete. The open set $O$ misses them all.
At any point $x$ outside $O$, choose $n+1$ distinct members of
$M(x)$, even if $M(x)$ is infinite. Their intersection is an open
neighbourhood meeting only the $F_s$ indexed by exactly those members.

Expand the $F_s$ to pairwise disjoint open neighbourhoods by collectionwise
normality. Their closed cores have closed union by discreteness.
By [normality](collectionwise-normal-implies-normal.md), take an open
neighbourhood of that closed union whose closure lies in the union of
the expansions. Intersect each expansion with this neighbourhood and
with one member of $s$. The resulting open sets still contain the $F_s$
and are locally finite. Indeed, inside the union of the expansions each
point can meet at most one of the sets in a suitable neighbourhood, and
outside it a neighbourhood misses them all. Adjoining this family to
the previous one completes the induction.

**Combining the families.** The resulting countably many locally finite
families together cover the space. Write $B_i$ for their respective
unions. The space is [shrinking](submetacompact-normal-implies-shrinking.md)
and hence [countably paracompact](shrinking-implies-countably-paracompact.md).
Take a locally finite open refinement of the cover by the $B_i$.
For each member $A$ choose $i$ with $A\subseteq B_i$ and intersect $A$
with every member of the $i$-th family.

These intersections refine the original cover and cover the space.
Near any point only finitely many $A$ need be considered, and for
each such $A$ we can further shrink the neighbourhood to meet only
finitely many members of the associated family. This proves local
finiteness. $\blacksquare$
