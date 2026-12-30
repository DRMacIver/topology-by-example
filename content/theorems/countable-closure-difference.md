---
name: A countable closure difference gives hereditary separability
kind: general
concerns: {properties: [hereditarily-separable, separable]}
status: lean
lean: TopologyByExample.UltrafilterRows.AlmostClosure.hereditary
references:
  - source: juhasz-kunen-rudin-1976
    locator: '§1, pp. 998–1001'
    note: 'construction of a refined topology on a set of reals'
---
## Statement

Let $e:X\to Y$ be an injection into a second-countable space.
Suppose that for every $A\subseteq X$ the **closure difference**
$$
D(A)=e^{-1}[\overline{e[A]}]\setminus\overline A
$$
is countable. Then $X$ is [hereditarily separable](../properties/hereditarily-separable.md).
Continuity of $e$ is unnecessary.

## Proof

For $S\subseteq X$ choose a countable $B\subseteq S$ with $e[B]$
dense in $e[S]$. Then $S\setminus\overline B\subseteq D(B)$.
Add those countably many missed points to $B$ to get a countable
dense subset of $S$. $\blacksquare$
