---
name: 'Essential members of finite covers'
kind: general
concerns:
  properties: [point-countable-base]
status: lean
lean: TopologyByExample.BasisMultiplicity.countable_essential
---
## Statement

Let $\mathcal B$ be a point-countable family of sets, let $S$ be any set
and fix $n\in\mathbb N$. Only countably many members of $\mathcal B$ can
be indispensable in a cover of $S$ by at most $n$ members. A member is
indispensable if removing it leaves a point of $S$ uncovered.

## Proof

We induct on $n$ simultaneously for all $S$. There is nothing to
prove when $n=0$ or $S$ is empty. For the induction step fix $x\in S$.
Given a cover of size at most $n+1$, choose a member $V$ containing $x$.
Any indispensable member other than $V$ remains indispensable after
deleting $V$ and restricting the covering problem to $S\setminus V$.
For each $V$ the induction hypothesis gives only countably many possible
members of this kind. Since only countably many $V$ contain $x$, the
whole family in question is countable. $\blacksquare$
