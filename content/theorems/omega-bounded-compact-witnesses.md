---
name: 'Simultaneous compact witnesses in $\omega$-bounded spaces'
kind: general
concerns:
  properties: [omega-bounded, compact, countable-tightness]
status: lean
lean: TopologyByExample.CompactFan.Together.of_omega
---
## Statement

Suppose $X$ is [$\omega$-bounded](../properties/omega-bounded.md)
and has [countable tightness](../properties/countable-tightness.md).
Whenever $x\in\bigcap_n\overline{A_n}$ for a sequence of subsets of
$X$, there is a [compact](../properties/compact.md) subspace $K$ containing
$x$ with $x\in\overline{K\cap A_n}$ for every $n$.

## Proof

Take countable sets $D_n\subseteq A_n$ with $x\in\overline{D_n}$.
The closure of $\bigcup_n D_n$ is compact by $\omega$-boundedness
and works for all the $A_n$. $\blacksquare$
