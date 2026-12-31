---
name: 'Compact subgroup tests for the stronger $\alpha$-properties'
kind: general
concerns:
  properties: [admits-topological-group-structure, k-menger, alpha-4, alpha-3, alpha-2, alpha-1-5, alpha-1]
status: lean
lean: TopologyByExample.Alpha.CompactTails.criterion
---
## Statement

Let $G$ be a
[topological group](../properties/admits-topological-group-structure.md)
which is [$k$-Menger](../properties/k-menger.md), satisfies
[$\alpha_4$](../properties/alpha-4.md) and has a neighbourhood base of
open subgroups at the identity.

Each of the following properties is equivalent to its corresponding
test. Given countably infinite sets $S_n$ converging to a common point
$x$, find a [compact](../properties/compact.md) subgroup $K$ such that
the right coset $Kx$ meets the indicated requirement.

* For [$\alpha_1$](../properties/alpha-1.md), $Kx$ contains all but
  finitely many points of every $S_n$.
* For [$\alpha_{1.5}$](../properties/alpha-1-5.md), require the $S_n$
  to be pairwise disjoint. Then $Kx$ must contain all but finitely
  many points of $S_n$ for infinitely many $n$.
* For [$\alpha_2$](../properties/alpha-2.md), $Kx$ meets every $S_n$
  in infinitely many points.
* For [$\alpha_3$](../properties/alpha-3.md), $Kx$ meets infinitely
  many $S_n$ in infinitely many points each.

## Proof

*From a converging set to a coset.* Enumerate a witnessing set $A$
without repetitions and multiply each term on the right by $x^{-1}$.
The resulting sequence converges to the identity, so
[some tail lies in a compact subgroup](nonarchimedean-k-menger-compact-tail.md)
$K$. Thus $Kx$ misses at most finitely many points of $A$, which
preserves each of the four requirements.

*From a coset to a converging set.* The compact subgroup $K$
[inherits $\alpha_4$](alpha-properties-hereditary.md). Being compact,
it is $\omega$-bounded and hence
[has $\alpha_1$](alpha-4-omega-bounded-group-implies-alpha-1.md).
Translation gives the same property on $Kx$.

For each $n$ such that $S_n\cap Kx$ is infinite, this intersection
converges to $x$ in $Kx$. There are infinitely many such $n$ in all
four cases. Apply $\alpha_1$ in $Kx$ to these intersections. The
resulting set lies in the union of the $S_n$, converges to $x$ and
omits at most finitely many points of each intersection. It therefore
satisfies the required condition. $\blacksquare$
