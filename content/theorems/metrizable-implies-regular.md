---
name: Metrizable spaces are regular
kind: implication
hypotheses: [metrizable]
conclusion: regular
axioms: []
status: lean
lean: instance
cross_ids:
  pi-base: [T000264, T000177, T000570, T000035]
---
## Statement

Every metrizable space is regular.

## Proof

Let $d$ be a metric inducing the topology of $X$, let $F \subseteq X$ be closed,
and let $x \in X \setminus F$. Since $X \setminus F$ is open, there is $r > 0$
such that the ball $B(x, 2r)$ misses $F$. Put
$$U = B(x, r), \qquad V = \bigcup_{y \in F} B(y, r).$$
These are open sets containing $x$ and $F$ respectively. We show that they are
disjoint. Suppose $z \in U$ and $z \in B(y, r)$ with $y \in F$. Then
$d(x, y) \le d(x, z) + d(z, y) < 2r$, so $y \in B(x, 2r)$, which contradicts
$B(x, 2r) \cap F = \emptyset$. $\blacksquare$
