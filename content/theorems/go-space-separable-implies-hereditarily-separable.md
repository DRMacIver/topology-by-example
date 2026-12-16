---
name: 'Separable generalized ordered spaces are hereditarily separable'
kind: implication
hypotheses: [go-space, separable]
conclusion: hereditarily-separable
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.hereditarilySeparable
cross_ids:
  pi-base: [T000294]
---
## Statement

Every separable generalized ordered space is hereditarily separable.

## Proof

Fix a countable dense set $D$. The space satisfies the countable
chain condition.

Every subset $S$ has a countable cofinal subset. If $S$ has a
greatest element, take just that element. Otherwise choose a maximal
disjoint family of nonempty open intervals with right endpoint in $S$.
The family is countable by the countable chain condition, and its
right endpoints are cofinal. Indeed, above any $s\in S$ there are
three further points of $S$, so some chosen interval must meet the
interval between the first and last of these points. Reversing the
order gives a countable coinitial subset too.

Given a subspace $A$, for each $d\in D$ choose a countable cofinal
subset of $A\cap(-\infty,d]$ and a countable coinitial subset of
$A\cap[d,\infty)$. The union of these sets is dense in $A$. Indeed,
a convex neighbourhood of $x\in A$ contains some $d\in D$, so one
of the chosen points lies between $x$ and $d$, endpoints included.
$\blacksquare$
