---
name: Meeting dense families of infinite sets up to the tower number
kind: general
status: lean
lean: TopologyByExample.meetsDenseFamilies_towerNumber
---
## Statement

Given at most $\mathfrak t$ families of infinite subsets of $\mathbb N$, each dense under inclusion, there is a free [ultrafilter](../glossary/filter-and-ultrafilter.md) on $\mathbb N$ containing a member of each family.

Here $\mathfrak t$ is the [tower number](../axioms/tower-number-aleph-one.md). A family is dense under inclusion if every infinite subset of $\mathbb N$ has an infinite subset in the family.

## Proof

List the families as $(\mathcal D_\alpha)_{\alpha<\lambda}$ with $\lambda$ the initial ordinal of their cardinality. We shall choose $B_\alpha\in\mathcal D_\alpha$ strictly decreasing modulo finite sets.

Suppose all earlier choices have been made. There are fewer than $\mathfrak t$ of them, so they have an infinite pseudo-intersection $A$, for otherwise they would form a tower. At the first step take $A=\mathbb N$. Split $A$ into two infinite parts and take $B_\alpha\in\mathcal D_\alpha$ inside the first part. It is almost contained in every predecessor. The second part witnesses that every predecessor has infinitely many points outside $B_\alpha$.

The chosen sets together with the cofinite sets have the finite intersection property. In a finite selection the last chosen $B_\alpha$ loses only finitely many points on intersecting it with the others. If no $B_\alpha$ occurs the intersection is cofinite. Extend the resulting filter to an ultrafilter. It is free since it contains every cofinite set, and each $B_\alpha$ belongs to it. $\blacksquare$
