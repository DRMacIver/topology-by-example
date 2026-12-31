---
name: 'Countability of weakly first countable $T_1$ spaces of finite rank and countable extent when $\mathfrak b>\aleph_1$'
kind: implication
hypotheses: [weakly-first-countable, t1, finite-cantor-bendixson-rank, countable-extent]
conclusion: countable
axioms: ['~bounding-number-aleph-one']
status: lean
lean: TopologyByExample.RadialMore.Weak.countable_of_extent
lean_proof: >-
  @TopologyByExample.RadialMore.Weak.countable_of_extent X t h1 h2 h3 h4 a1
---
## Statement

Assume [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every [weakly first countable](../properties/weakly-first-countable.md)
[$T_1$](../properties/t1.md) space of
[finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md)
and [countable extent](../properties/countable-extent.md)
is [countable](../properties/countable.md).

## Proof

Work backwards from the empty derivative. Each derivative is closed,
since passing to the next removes a relatively open subset. Suppose $S$
is one of these derivatives and its successor $D$ is countable. Take
[weak base indices](weak-base-isolated-bounds.md) $f_z:D\to\mathbb N$
for $z\in S\setminus D$, using $U=X$. Countable extent implies that
only countably many $z$ can satisfy any one pointwise bound on $f_z$.

If $S\setminus D$ were uncountable, take $\aleph_1$ distinct points
there. Identify $D$ with a subset of $\mathbb N$ and extend the
corresponding functions by zero. By the assumption on $\mathfrak b$,
one function $g$ eventually dominates all of them. Each of these
functions lies below $i\mapsto\max\{m,g(i)\}$ everywhere for some
$m\in\mathbb N$, by taking $m$ large enough at the finitely many
exceptional coordinates. These countably many pointwise bounds can
account for only countably many of our chosen points, a contradiction.
This proves countability of $S$ and so of the whole space. $\blacksquare$
