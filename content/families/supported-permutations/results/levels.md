---
name: 'Support levels in Hausdorff topologies'
order: 7
status: lean
lean: TopologyByExample.PointwisePerm.Data.shift_levels
references:
  - source: banakh-guran-protasov-permutation-topologies
    locator: 'Theorem 6.1, arXiv pp. 7–8, and Corollary 6.3, p. 8'
    note: The source treats the restricted Zariski topology on the finitary group and Hausdorff shift-invariant topologies on that group.
---
## Statement

Equip $G$ with any Hausdorff topology for which all left and right
translations are continuous. The set of permutations moving at most
$n$ points is closed. The set of permutations moving exactly $n$
points is discrete.

## Proof

Noncommutation with a fixed element is an open condition, since
the two translations are continuous and the diagonal is closed.
Suppose $g$ moves $x$. Choose $n+1$ distinct points $y$ outside
$\{x,g(x)\}$ and require noncommutation with each $(x\,y)$.
All these tests hold at $g$. A permutation of support size at most
$n$ passing them must move $x$. Otherwise it fixes both endpoints
of at least one of these transpositions and commutes with it.

At a permutation moving more than $n$ points apply the tests at
$n+1$ moved points. Their common neighbourhood excludes the entire
set of permutations moving at most $n$ points. At one moving exactly
$n$ points apply them at all $n$ moved points. On the exact level
this prescribes the whole support, leaving only finitely many
permutations. The $T_1$ property allows all the others to be removed. $\blacksquare$
