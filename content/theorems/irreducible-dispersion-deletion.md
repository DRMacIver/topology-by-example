---
name: Countable deletions from a sequentially closed set
kind: general
concerns: {properties: [pseudoradial, sequential]}
status: lean
lean: TopologyByExample.FanTightness.mem_closure_sdiff_countable
---
## Statement

Let $A$ be sequentially closed in a
[pseudoradial](../properties/pseudoradial.md) space.
For every countable set $E$,
$$
\overline A\setminus A\subseteq\overline{A\setminus E}.
$$

## Proof

Put $F=\overline{A\setminus E}$. It suffices to show that $A\cup F$
is closed. Take a transfinite sequence in this union converging to
$y\notin F$. A tail lies in $A\setminus F\subseteq E$.

If some value occurs cofinally, the constant sequence at that value
converges to $y$. Otherwise the indices at which each value occurs
are bounded away from the end. The countably many bounds are cofinal,
so there is an ordinary sequence in $A$ converging to $y$.
In both cases $y\in A$. Pseudoradiality now gives closedness.
$\blacksquare$
