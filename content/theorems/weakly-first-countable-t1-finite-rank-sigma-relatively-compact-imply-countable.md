---
name: 'Countability from relatively compact pieces in finite rank'
kind: implication
hypotheses: [weakly-first-countable, t1, finite-cantor-bendixson-rank, sigma-relatively-compact]
conclusion: countable
status: lean
lean: TopologyByExample.RadialMore.Weak.countable_of_sigma
---
## Statement

Every [σ-relatively compact](../properties/sigma-relatively-compact.md)
[weakly first countable](../properties/weakly-first-countable.md)
[$T_1$](../properties/t1.md) space $X$ of
[finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md)
is [countable](../properties/countable.md).

## Proof

Cover $X$ by countably many sets $V_n$ such that every open cover of
$X$ has a finite subfamily covering each given $V_n$. Work backwards
from the empty derivative. Each derivative is closed since its
relatively isolated points form a relatively open set and the
initial space is closed in itself.

For a derivative $S$ whose next derivative is countable, the
[countable trace lemma](weak-base-countable-trace.md) with $U=X$
and $V=V_n$ gives countability of every $S\cap V_n$. Their union
is $S$, so $S$ is countable. This applies down to $X$ itself. $\blacksquare$
