---
name: 'The property $\alpha_3$ at infinity from a complete uniformity'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.dieudonne-complete, ~arg1.weakly-locally-compact, ~arg1.alpha-3, result.alpha-3]
status: lean
lean: TopologyByExample.Alpha.three_onePoint_dieudonne
lean_proof: "fun h k a ↦ @TopologyByExample.Alpha.three_onePoint_dieudonne X t h k a"
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
of a [Dieudonné complete](../properties/dieudonne-complete.md)
[weakly locally compact](../properties/weakly-locally-compact.md)
space with [$\alpha_3$](../properties/alpha-3.md) has $\alpha_3$.

## Proof

At points of $X$ we can work in the open copy of $X$, since it
contains all but finitely many points of each converging set.

Let $S_n$ be countably infinite sets converging to $\infty$ and
delete $\infty$ from each. Put $C=\bigcup_n S_n$. The sets $P$
such that $S_n\setminus P$ is finite for all sufficiently large $n$
form a proper filter on $X$. Extend it to an
[ultrafilter](../glossary/filter-and-ultrafilter.md) $p$. It contains
$C$ and the complement of every closed compact subset of $X$.

*Small balls outside the ultrafilter.* Fix a compatible complete
uniformity. Every point has a closed compact neighbourhood, since
the space is
[completely regular](dieudonne-complete-implies-completely-regular.md)
and a closed neighbourhood inside a compact neighbourhood is compact.
Thus $p$ has no limit in $X$ and cannot be Cauchy. Take an
entourage $D$ with $P\times P\not\subseteq D$ for every $P\in p$,
and a symmetric entourage $R$ with $R^2\subseteq D$. No set
$R[y]=\{z:(z,y)\in R\}$ belongs to $p$.

*Selecting the sets.* Enumerate $C$ as $c_0,c_1,\ldots$ and put
$B_j=C\setminus\bigcup_{i\le j}R[c_i]$. Then $B_j\in p$. For
each compact $K$ some $B_j$ misses $K$. Indeed, choose a symmetric
entourage $V$ with $V^2\subseteq R$ and cover $K$ by finitely many
sets $V[y]$ using their interiors. In each of these sets meeting
$C\cap K$ choose a centre $c_i$ from that intersection. The resulting
sets $R[c_i]$ cover $C\cap K$.

Choose $n_j>j$ with $T_j=S_{n_j}\cap B_j$ infinite. Otherwise
$X\setminus B_j$ would belong to the original filter. Every closed
compact $K$ meets only finitely many $T_j$, each in finitely many
points, so $\bigcup_j T_j$ converges to $\infty$. It meets
infinitely many $S_n$ in infinite sets. $\blacksquare$
