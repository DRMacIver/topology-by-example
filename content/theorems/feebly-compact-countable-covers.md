---
name: A countable open cover criterion for feeble compactness
kind: general
concerns:
  properties: [feebly-compact]
status: lean
lean: TopologyByExample.FeeblyCompactSpace.iff_countable
---
## Statement

A space $X$ is [feebly compact](../properties/feebly-compact.md) if and only if
each countable open cover has a finite subfamily with dense union.

## Proof

*From feeble compactness to dense unions.* Finite covers already suffice as they stand.
List a countably infinite open cover as $(U_n)_{n\in\mathbb N}$.
If no finite subfamily has dense union, each $V_n=X\setminus\overline{\bigcup_{i\le n}U_i}$
is nonempty and open. At a point $x$ whose every neighbourhood meets infinitely many $V_n$,
choose $m$ with $x\in U_m$. Then $U_m$ misses all $V_n$ for $n\ge m$, a contradiction.

*From dense unions to feeble compactness.* Given a sequence $(V_n)$ of nonempty open sets,
put $U_m=X\setminus\overline{\bigcup_{i\ge m}V_i}$.
If no point has every neighbourhood meeting infinitely many $V_n$, these $U_m$ cover $X$.
They increase with $m$, so some $U_m$ must be dense. But $U_m$ misses $V_m$. $\blacksquare$
