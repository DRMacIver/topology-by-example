---
name: Metrizable spaces are regular
kind: implication
hypotheses: [metrizable]
conclusion: regular
axioms: []
status: lean
lean: instance
---
## Statement

Every metrizable space is regular.

## Proof

Let $d$ be a metric inducing the topology, $F$ a closed set and $x \notin F$.
As $X \setminus F$ is open, some ball $B(x, 2r)$ with $r > 0$ misses $F$. The
open sets $U = B(x, r)$ and $V = \bigcup_{y \in F} B(y, r)$ contain $x$ and $F$
respectively. They are disjoint: if $z \in U$ and $z \in B(y, r)$ with
$y \in F$, then $d(x, y) \le d(x, z) + d(z, y) < 2r$, so $y \in B(x, 2r)$,
which misses $F$. $\blacksquare$
