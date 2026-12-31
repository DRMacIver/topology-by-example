---
name: 'Closed graphs from countable fan tightness and unique sequential limits'
kind: general
concerns:
  properties: [pseudoradial, unique-sequential-limits, countable-fan-tightness, first-countable]
status: lean
lean: TopologyByExample.FanTightness.closed_graph
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) with
[unique sequential limits](../properties/unique-sequential-limits.md)
and [countable fan tightness](../properties/countable-fan-tightness.md).
For every [first countable](../properties/first-countable.md) space $A$
and continuous map $f:A\to X$, the graph of $f$ is closed in $A\times X$.

## Proof

Suppose $(a,x)$ is in the closure of the graph with $x\ne f(a)$.
Let $B_n$ be a decreasing neighbourhood base at $a$.
For each $n$ we have $x\in\overline{f[B_n]\setminus\{x\}}$. Indeed,
we can first intersect $B_n$ with the preimage of the open set
$X\setminus\{x\}$ and still have a neighbourhood of $a$.

By [countable strong fan tightness](pseudoradial-countable-fan-tightness-implies-countable-strong-fan-tightness.md)
choose $y_n\in f[B_n]\setminus\{x\}$ with $x$ in the closure of the
chosen set. Lifting $y_n$ to a point of $B_n$ shows that $y_n\to f(a)$.
The [range with its limit](pseudoradial-us-closed-sequences.md) is
closed and misses $x$, a contradiction. $\blacksquare$
