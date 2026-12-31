---
name: 'A sequentially open set with compact closure in an $\alpha_4$ group'
kind: general
concerns:
  properties: [admits-topological-group-structure, t2, strategically-k-menger, alpha-4]
status: lean
lean: TopologyByExample.Alpha.Absorber.compact_neighbourhood
---
## Statement

Let $G$ be a [Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
with [$\alpha_4$](../properties/alpha-4.md). If $G$ is
[strategically $k$-Menger](../properties/strategically-k-menger.md),
there is a sequentially open set $U$ containing the identity $e$ with
[compact](../properties/compact.md) closure. A set is sequentially open
if every sequence converging to a point of the set is eventually in it.

## Proof

Take the [set $V$ given by the game](alpha-4-strategic-k-menger-absorption.md)
at $e$. It contains $e$ and all but finitely many points of each set
converging to $e$. Each open cover of $G$ has a finite subfamily
covering $V$.

Its closure is compact. Indeed, given an open cover of $\overline V$ by
open sets in $G$, add $G\setminus\overline V$ to cover $G$. By
[regularity](admits-group-implies-completely-regular.md), refine to an
open cover whose members have closures lying in members of this
extended cover. Finitely many refined sets meeting $V$ cover $V$,
so their closures cover $\overline V$ and lie in members of the
original cover.

Let $U$ be the complement of the set of limits of sequences in
$G\setminus V$. Then $U\subseteq V$, and $U$ is sequentially open by
[idempotence of sequential closure](alpha-4-group-sequential-closure.md).
If a sequence outside $V$ converged to $e$, its range would be a set
converging to $e$ and would therefore be finite. This is impossible
since that finite set is closed and misses $e$. Thus $e\in U$.
$\blacksquare$
