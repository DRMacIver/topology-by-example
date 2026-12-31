---
name: 'Marked sums of a space with at least two points have a retract that is not closed'
kind: general
concerns: {properties: [closed-retracts, separable, hyperconnected]}
status: lean
lean: TopologyByExample.SectionSum.not_closed_retracts
---
## Statement

Let $K$ be a space with at least two points and let $p$ be an
[ultrafilter](../glossary/filter-and-ultrafilter.md) on $\mathbb N$. Then no
[marked sum](section-sum-density.md) $X(p,a)$ of copies of $K$
[has closed retracts](../properties/closed-retracts.md).

## Proof

Map each row to its own mark. The preimage of any nonempty open set
is a union of rows indexed by a member of $p$, hence open. This map
fixes all the marks and misses some other point. Since the marks are
dense, the retract is not closed. $\blacksquare$

The proof shows that the set of marks is a countable dense proper retract of
$X(p,a)$.
