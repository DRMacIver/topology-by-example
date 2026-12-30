---
name: 'A subspace of a space with bridges is Hausdorff exactly when no bridge shares an approach with its marks'
kind: general
concerns:
  properties: [t2, locally-hausdorff, arc-connected]
status: lean
lean: TopologyByExample.LineBridges.Rows.hausdorff_iff
---
## Statement

Let $S$ be a subspace of the enlarged space in the
[construction by rows of bridges](line-bridges-constant.md), with
charts $a_{in}$, marks $p_{in}$ and bridges $b_{in}$. Then $S$ is
[Hausdorff](../properties/t2.md) if and only if the
following conditions hold for every $b_{in}\in S$.

* If $p_{in}\in S$, then $S$ misses $a_{in}((-\epsilon,0))$
  for some $\epsilon>0$.
* If $p_{i,n+1}\in S$, then $S$ misses
  $a_{i,n+1}((0,\epsilon))$ for some $\epsilon>0$.

## Proof

A bridge and either of its marks share the indicated one-sided
approach. If $S$ meets every short half-interval on that side,
the two points have no disjoint neighbourhoods in $S$.

For the converse, take two distinct points of $S$. They have
disjoint neighbourhoods in the enlarged space unless they are a
bridge and one of its marks, as in the proof that
[fixing the first mark of a dense row fixes every point](line-bridges-trivial-stabilizer.md).
In the remaining case, after shortening the interval at the bridge, all points
of its neighbourhood in $S$ other than itself are on the side
belonging to the other mark. The marks have disjoint open
neighbourhoods in $Y$. Shorten the interval again so that the
remaining side lies in the neighbourhood of that other mark.
This separates the two points in $S$. $\blacksquare$
