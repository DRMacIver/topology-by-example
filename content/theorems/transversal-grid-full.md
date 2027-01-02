---
name: 'Graph tests for failure of the full transversal dichotomy'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Grid.full_tests
---
## Statement

Write $\mathfrak b$ for the [bounding number](bounding-dominating-splitting-numbers.md).
Write $\mathbb N^2$ in rows $\{n\}\times\mathbb N$. There is a family
of at most $\mathfrak b$ subsets of this grid, each meeting each row
in a finite set, with the following properties. Say a set *passes* if
it has finite intersection with every member of the family.

* After thinning each row to any infinite subset, one can choose one
  point in each thinned row so that the set of choices passes.
* Every passing set is cofinite in only finitely many rows.

## Proof

Use the [unbounded family with eventually different selections](unbounded-family-different-selections.md).
For each strictly increasing function $f$ in the family, take its graph
as a test. Given the infinite sets $M_n$ of available entries, choose
$m(n)\in M_n$ so that $m$ is eventually different from each $f$.
Its graph meets the test for $f$ only where $m(n)=f(n)$.

Suppose $A$ contains a tail of each row with index in an infinite set $S$.
For $n\in S$ choose $g(n)$ so that $(n,m)\in A$ for every $m\ge g(n)$.
Extend $g$ arbitrarily to $\mathbb N$. By
[unboundedness on $S$](transversal-grid-often.md) some $f$ satisfies
$g(n)\le f(n)$ for infinitely many $n\in S$. Its graph meets $A$
infinitely. $\blacksquare$
