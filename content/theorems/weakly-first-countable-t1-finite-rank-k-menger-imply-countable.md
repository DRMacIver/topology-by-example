---
name: 'Countability from the $k$-Menger property in finite rank'
kind: implication
hypotheses: [weakly-first-countable, t1, finite-cantor-bendixson-rank, k-menger]
conclusion: countable
status: lean
lean: TopologyByExample.RadialMore.Weak.countable_of_k_menger
---
## Statement

Every [$k$-Menger](../properties/k-menger.md)
[weakly first countable](../properties/weakly-first-countable.md)
[$T_1$](../properties/t1.md) space of
[finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md)
is [countable](../properties/countable.md).

## Proof

Work backwards from the empty derivative. The derivatives are closed
since each step removes a relatively open subset. For any derivative
$S$ whose next derivative is countable, apply the
[countable trace lemma](weak-base-countable-trace.md) with $U=X$
and $V$ any compact subset of $X$. Thus every compact set meets
$S$ in a countable set. The
[compact trace criterion](weak-base-k-menger-countable-traces.md)
shows $S$ is countable. The zeroth derivative is $X$. $\blacksquare$
