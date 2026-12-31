---
name: 'Weakly locally compact, weakly first countable $T_1$ spaces of finite Cantor–Bendixson rank are locally countable'
kind: implication
hypotheses: [weakly-first-countable, t1, finite-cantor-bendixson-rank, weakly-locally-compact]
conclusion: locally-countable
status: lean
lean: TopologyByExample.RadialMore.Weak.locally_of_compact
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[weakly first countable](../properties/weakly-first-countable.md)
[$T_1$](../properties/t1.md) space of
[finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md)
is [locally countable](../properties/locally-countable.md).

## Proof

Work backwards from the empty derivative. Each derivative is closed,
as each step removes a relatively open subset. For successive
derivatives $S,S'$, suppose every point has an open neighbourhood
meeting $S'$ in a countable set.

Fix $x$ and a compact neighbourhood $K$ of $x$. Finitely many of these
open sets cover $K$. Their union $U$ meets $S'$ in a countable set,
and every open cover of $U$ has a finite subfamily covering $K$.
The [countable trace lemma](weak-base-countable-trace.md) gives
countability of $S\cap K$. Thus the interior of $K$ is an open
neighbourhood of $x$ meeting $S$ in a countable set. The zeroth
derivative is the whole space. $\blacksquare$
