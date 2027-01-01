---
name: "A large $Q$-set gives a completely normal compactum separating the transversal dichotomies"
kind: general
concerns:
  properties: [completely-normal, compact, t2, separable, hereditarily-realcompact, finite-cantor-bendixson-rank, strongly-frechet-urysohn, countable-strong-fan-tightness, alpha-3, alpha-2, partial-transversal-dichotomy, full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.TransversalLevels.ZFC.exists_completelyNormal_of_qSet
---
## Statement

Let $T$ be a [$Q$-set](../axioms/uncountable-q-set.md) in Cantor space
of cardinality at least the [bounding number](bounding-dominating-splitting-numbers.md)
$\mathfrak b$. Then there exists a
[completely normal](../properties/completely-normal.md) space satisfying
[conditions $(\ast_{\mathfrak b})$](full-transversal-compact-sharp.md).

## Proof

Take an [unbounded family $S$ admitting eventually different selections](unbounded-family-different-selections.md)
of size at most $\mathfrak b$. Every member is strictly increasing.
By the [definition of $\mathfrak b$](bounding-dominating-splitting-numbers.md)
the size is exactly $\mathfrak b$, so there is an injection
$e:S\to T$.

Use $e(f)$ as the label of $f$ in the
[tagged level construction](tagged-level-compactum-labels.md).
The resulting space satisfies $(\ast_{\mathfrak b})$ for every
such injection. Since the labels lie in the $Q$-set $T$, the
[separation argument on the two tags](q-set-tagged-level-normal.md)
gives complete normality. $\blacksquare$
