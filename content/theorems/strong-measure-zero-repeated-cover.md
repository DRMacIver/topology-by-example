---
name: Repeated coverage of a strong measure zero set
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.StrongMeasureZero.frequently_mem
---
## Statement

Suppose a subset $S$ of a pseudometric space $M$ has
[strong measure zero](delta-strong-measure-zero.md). For every
sequence of positive radii $(\varepsilon_n)_{n\in\mathbb N}$
there are centres $c_n\in M$ such that each point of $S$ lies in
$B(c_n,\varepsilon_n)$ for infinitely many indices $n$.

## Proof

Partition $\mathbb N$ into countably infinitely many infinite sets.
On each set of indices apply strong measure zero to the corresponding
subsequence of radii. Combining the resulting covers gives at least
one hit for each point on every set of indices. $\blacksquare$
