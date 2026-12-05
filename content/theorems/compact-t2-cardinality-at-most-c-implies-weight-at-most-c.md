---
name: Compact Hausdorff spaces of cardinality at most $\mathfrak{c}$ have weight at most $\mathfrak{c}$
kind: implication
hypotheses:
- compact
- t2
- cardinality-at-most-c
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space of [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md) has [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md).

## Proof

For each ordered pair of distinct points $(x, y)$, choose disjoint open sets $U_{x,y} \ni x$ and $V_{x,y} \ni y$. For any open $W \ni x$, the closed set $X \setminus W$ is compact and covered by $\{V_{x,y} : y \notin W\}$, so finitely many $V_{x,y_1}, \dots, V_{x,y_n}$ cover $X \setminus W$; then $x \in \bigcap_{i=1}^n U_{x,y_i} \subseteq W$. Thus finite intersections of the sets $U_{x,y}$ form a basis of cardinality at most $\max(|X \times X|, \aleph_0) \le \mathfrak{c}$. $\blacksquare$
