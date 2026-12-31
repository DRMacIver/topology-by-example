---
name: 'Reaching a prescribed limit by finite selections'
kind: general
concerns:
  properties: [countable-fan-tightness, sequential, frechet-urysohn, t1]
status: lean
lean: TopologyByExample.FanTightness.reaches
---
## Statement

Let $X$ be a [sequential](../properties/sequential.md)
[$T_1$](../properties/t1.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md).
Suppose $A\subseteq X$, $x\in X$ and there are decreasing sets
$V_n$ with
$$
x\in\overline{A\cap V_n}\quad\text{for every }n,\qquad
\bigcap_n\overline{V_n}=\{x\}.
$$
Then a sequence in $A$ converges to $x$. The sets $V_n$ need not
be neighbourhoods.

## Proof

Assume $x\notin A$, since otherwise a constant sequence suffices.
Take finite $B_n\subseteq A\cap V_n$ with $x\in\overline B$ for
$B=\bigcup_n B_n$. For every $m$,
$$
\overline B\subseteq \bigcup_{n<m} B_n\ \cup\ \overline{V_m},
$$
since the first union is finite and closed. Consequently
$\overline B\setminus B=\{x\}$. Sequentiality supplies a sequence
in $B$ with a limit outside $B$, and the limit must be $x$.
$\blacksquare$
