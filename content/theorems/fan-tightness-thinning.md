---
name: Thinning a set at a point by countable fan tightness
kind: general
concerns: {properties: [countable-fan-tightness, countable-tightness]}
status: lean
lean: TopologyByExample.FanTightness.thin
references:
  - {source: bella-malykhin-1998-tightness-resolvability, locator: "Proposition 3.1, p. 182", note: "a similar selection of finite sets, giving a discrete set accumulating at the point"}
---
## Statement

Suppose $X$ has [countable fan tightness](../properties/countable-fan-tightness.md),
$x\in\overline B$, and $x\notin\overline{W_i}$ for each member
of a sequence $(W_i)_{i\in\mathbb N}$ of subsets of $X$.
Then there is a $C\subseteq B$ with $x\in\overline C$ such that
$C\cap W_i$ is finite for every $i$.

## Proof

For each $n$, remove the first $n+1$ closed sets
$\overline{W_0},\ldots,\overline{W_n}$ from $B$. The remainder
still has $x$ in its closure. Choose finite subsets of these
remainders whose union $C$ has $x$ in its closure. Only the
first $i$ finite choices can meet $W_i$. $\blacksquare$
