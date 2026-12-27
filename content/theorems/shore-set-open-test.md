---
name: Testing shore sets by finitely many open sets
kind: general
concerns:
  properties: [compact, metrizable, connected]
status: lean
lean: TopologyByExample.ShoreSets.metric_iff
---
## Statement

Let $A$ be a subset of a compact pseudometric space $X$. The following
conditions are equivalent.

* For every finite family of nonempty open sets there is a nonempty
  compact connected set disjoint from $A$ meeting every member.
* For every $\varepsilon>0$ there is such a set disjoint from $A$
  within distance less than $\varepsilon$ of every point of $X$.

A set satisfying the first condition is called a **shore set**.

## Proof

For the forward implication, test against a finite cover by open balls
of radius $\varepsilon/2$. Conversely, choose an open ball in each
of the finitely many open sets and take $\varepsilon$ smaller than
all the radii. For the empty family any positive $\varepsilon$ will
do. $\blacksquare$
