---
name: 'Developments from point-finite neighbourhood assignments'
kind: general
concerns:
  properties: [first-countable, t1, developable]
status: lean
lean: TopologyByExample.Develop.of_pointFinite_assignment
---
## Statement

Suppose $X$ is [first countable](../properties/first-countable.md) and
[T₁](../properties/t1.md). If each $x$ has an open neighbourhood $U_x$ such that
each point belongs to $U_x$ for only finitely many $x$, then $X$ is
[developable](../properties/developable.md).

## Proof

For each $x$ take a decreasing open neighbourhood base $(V_n(x))_{n\in\mathbb N}$
inside $U_x$. For fixed $x$ and a neighbourhood $W$ of $x$, we have
$V_n(x)\subseteq W$ for all large $n$. For each $y\ne x$ with $x\in U_y$, the
sets $V_n(y)$ eventually miss $x$, since $X\setminus\{x\}$ is open. Only finitely
many $y$ are involved. Thus in the cover $\{V_n(y):y\in X\}$ the star of $x$ is
contained in $W$ for all sufficiently large $n$. $\blacksquare$
