---
name: Compact initial segments from closed initial segments
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.HasClosedInitialSegments.compact_initial
---
## Statement

Let $r:X\to L$ map a topological space into a linearly ordered set.
Write $X_{<a}=\{x:r(x)<a\}$. Suppose $F\cap X_{<a}$ is closed
for every proper closed $F\subset X$ and every $a\in L$.

If $K\subseteq X$ is [compact](../properties/compact.md), then
$K\cap X_{<a}$ is compact for every $a\in L$.

## Proof

The empty set is compact. For a nonempty $K\cap X_{<a}$, take a
cover by open subsets of $X$ and choose a member $U$ meeting
$K\cap X_{<a}$. The part still to cover is
$$
K\cap\bigl((X\setminus U)\cap X_{<a}\bigr).
$$
Since $U$ is nonempty, the set in parentheses is closed by hypothesis.
The remaining part is therefore compact. A finite subcover of it
together with $U$ suffices. $\blacksquare$
