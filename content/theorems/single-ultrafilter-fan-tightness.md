---
name: Countable fan tightness at an ultrafilter characterizes P-points
kind: general
concerns: {properties: [countable-fan-tightness], spaces: [single-ultrafilter]}
status: lean
lean: TopologyByExample.UltrafilterFan.fan_characterization
references:
  - source: arhangelskii-bella-fan-tightness
    locator: Proposition 2, p. 567
---
## Statement

For a free ultrafilter $U$ on $\mathbb N$, let $X_U$ be the
[single ultrafilter space](../spaces/single-ultrafilter/index.md)
formed using $U$. Then $X_U$ has
[countable fan tightness](../properties/countable-fan-tightness.md)
if and only if $U$ is a [P-point](../glossary/p-point.md). This means that for every sequence
of members $A_n\in U$ there is a $B\in U$ such that $B\setminus A_n$
is finite for every $n$.

## Proof

Write $p$ for the extra point. A set of natural numbers has $p$
in its closure exactly when it belongs to $U$. If fan tightness
holds, choose finite sets $F_n\subseteq\bigcap_{i\le n}A_i$
whose union $B$ belongs to $U$. Then $B\setminus A_n$ is contained
in the union of the first $n$ finite sets.

Conversely, consider a sequence of sets with a common closure point.
If one row contains the point, just select it there. Otherwise the
point must be $p$, since all others are isolated, and the rows are
sets $A_n\in U$. Take a common
lower bound $B$ modulo finite sets and put
$$
F_n=A_n\cap\bigl(\{0,\ldots,n\}\cup(B\setminus A_{n+1})\bigr).
$$
These are finite. Each $k\in B\cap A_0$ is chosen in the row
immediately before it first leaves the sequence, or by row $k$ if
it stays that long. Thus $\bigcup_n F_n$ belongs to $U$. $\blacksquare$
