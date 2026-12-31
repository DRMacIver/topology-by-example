---
name: A finite subcover criterion for countability of a point-countable base
kind: general
concerns:
  properties: [point-countable-base, r0]
status: lean
lean: TopologyByExample.countable_basis_of_finite_subcovers
---
## Statement

Let $X$ be an [R₀ space](../properties/r0.md). Suppose there is a countable
family $\mathcal N$ of subsets of $X$ such that for each $x\in X$ and each
open cover $\mathcal C$ of $X$, some $A\in\mathcal N$ contains $x$ and
can be covered by finitely many members of $\mathcal C$.
Then every [point-countable base](../properties/point-countable-base.md)
of $X$ is countable.

## Proof

Fix a point-countable base $\mathcal B$. Let $U$ be a nonempty member
and choose $x\in U$. Since $X$ is R₀, the closure of $\{x\}$ lies in
$U$. Thus every point outside $U$ has a basic neighbourhood disjoint
from $\overline{\{x\}}$. Together with $U$, the basic open sets missing
$x$ form an open cover $\mathcal C$ of $X$.

Choose $A\in\mathcal N$ containing $x$ and a finite subfamily of
$\mathcal C$ covering $A$. The set $U$ is indispensable in this finite
cover, since it is the only member of $\mathcal C$ containing $x$.

For fixed $A$ and $n$, [only countably many members](point-countable-indispensable-members.md)
of $\mathcal B$ can be indispensable in covers of $A$ by at most $n$
members of $\mathcal B$. Taking the union over $A\in\mathcal N$ and
$n\in\mathbb N$ accounts for every nonempty member of $\mathcal B$.
Hence $\mathcal B$ is countable. $\blacksquare$
