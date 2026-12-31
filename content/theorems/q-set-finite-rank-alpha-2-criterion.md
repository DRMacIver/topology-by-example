---
name: 'An exact $Q$-set criterion for $\alpha_2$ in completely normal compacta of finite rank'
kind: general
concerns:
  properties: [compact, t2, completely-normal, finite-cantor-bendixson-rank, alpha-1, alpha-2]
status: lean
lean: TopologyByExample.Alpha.small_q_sets_iff_two_at_finite_rank
---
## Statement

The following are equivalent.

* Every [$Q$-set](../axioms/uncountable-q-set.md) in Cantor space has
  size below the [bounding number](../axioms/bounding-number-aleph-one.md)
  $\mathfrak b$.
* Every [completely normal](../properties/completely-normal.md)
  [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
  space of [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md)
  has [$\alpha_2$](../properties/alpha-2.md).

## Proof

*From the bound to $\alpha_2$.* Let $X$ be such a compactum.
Finite rank gives [weak $\sigma$-discreteness](finite-cantor-bendixson-rank-implies-weakly-sigma-discrete.md),
hence [$\sigma$-discreteness](weakly-sigma-discrete-implies-sigma-discrete.md).
For each countable $C\subseteq X$, compactness ensures that every open
cover of $X$ has a finite subfamily covering $C$. Thus each point of
$\overline C$ is [the limit of a sequence from $C$](sigma-discrete-relative-closure.md).
Each discrete subspace of $\overline C$ can therefore be
[coded by a $Q$-set](discrete-limits-q-set.md), giving the bound on
its size. The [criterion for $\alpha_1$](sigma-discrete-small-layers-alpha-1.md)
applies with $V=X$. A set containing all but finitely many points of
each of the given infinite sets meets each in infinitely many points,
giving $\alpha_2$.

*From $\alpha_2$ to the bound.* A $Q$-set of cardinality at least
$\mathfrak b$ gives a [counterexample with empty third derivative](q-set-finite-rank-alpha-3-not-alpha-2.md).
$\blacksquare$
