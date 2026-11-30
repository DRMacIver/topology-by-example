---
name: If the closure of every neighbourhood of $x$ is a neighbourhood of $y$, every regular open set containing $x$ contains $y$
kind: general
status: lean
lean: TopologyByExample.closure_mem_nhds_consequences
concerns:
  properties: [semiregular, t2]
---
## Statement

Let $x$ and $y$ be points of a space $X$ such that the closure of every neighbourhood of $x$ is a
neighbourhood of $y$. Then every neighbourhood of $x$ meets every neighbourhood of $y$; every
regular open set containing $x$ contains $y$; and if some open set contains $x$ but not $y$, then
$X$ is not [semiregular](../properties/semiregular.md).

## Proof

A set is *regular open* if it is the interior of its closure.

*Neighbourhoods meet.* Let $U$ be a neighbourhood of $x$ and $W$ one of $y$. Since
$\overline{U}$ is a neighbourhood of $y$, it contains $y$, so $W$ meets $U$.

*Regular open sets.* Let $V$ be regular open with $x \in V$. Then $V$ is a neighbourhood of $x$,
so $\overline{V}$ is a neighbourhood of $y$, and $y$ lies in the interior of $\overline{V}$, which
is $V$.

*Semiregularity.* Let $O$ be open with $x \in O$ and $y \notin O$. Every regular open set
containing $x$ contains $y$, so none lies in $O$. So the regular open sets do not form a base, and
$X$ is not semiregular. $\blacksquare$

In particular, if $x \ne y$ then $X$ is not Hausdorff, and if moreover $X$ is T₁, the open set
$X \setminus \{y\}$ shows that $X$ is not semiregular.
