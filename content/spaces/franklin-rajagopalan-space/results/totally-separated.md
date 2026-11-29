---
name: Totally separated
status: lean
lean: TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
order: 4
---
## Statement

For any two distinct points $x, y \in X$ there are disjoint open sets $U \ni x$
and $V \ni y$ with $U \cup V = X$.

## Proof

It suffices to find a set $W$, open and closed, containing exactly one of $x$
and $y$; then $W$ and $X \setminus W$ will do. Every singleton is closed, since
the space is [Hausdorff](../t2.md).

- If $x$ is a natural number, let $W = \{x\}$, which is open.
- If $y$ is a natural number, let $W = X \setminus \{y\}$.
- If both are indices, say $x < y$ after exchanging the roles of $x$ and $y$,
  let $W = D_x$, which is [open and closed](basic-sets-compact-clopen.md) and
  contains $x$ but not $y$. $\blacksquare$
