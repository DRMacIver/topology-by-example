---
name: 'Infinite capture and cofinite capture between $\alpha_2$ and $\alpha_{1.5}$'
kind: general
concerns:
  properties: [alpha-2, alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.two_not_half
---
## Statement

Suppose $X$ has [$\alpha_2$](../properties/alpha-2.md) and fails
[$\alpha_{1.5}$](../properties/alpha-1-5.md). At some $x$ there are
pairwise disjoint countably infinite sets $S_n$ converging to $x$
such that both assertions hold.

* Every set converging to $x$ contains almost all of $S_n$ for at
  most finitely many $n$.
* For any choice of infinite $T_n\subseteq S_n$, a single set converging
  to $x$ meets every $T_n$ in an infinite set.

## Proof

Take the disjoint family witnessing failure of $\alpha_{1.5}$. If
the first assertion failed, intersecting the offending set with
$\bigcup_n S_n$ would give a countably infinite witness to
$\alpha_{1.5}$ for this family. For the second assertion each $T_n$
still converges to $x$, so apply $\alpha_2$ to these sets.
$\blacksquare$
