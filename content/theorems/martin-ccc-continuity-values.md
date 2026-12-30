---
name: 'Countably many values at points of continuity'
kind: general
concerns:
  properties: [countable-chain-condition, second-countable, t1, functionally-countable]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.image
---
## Statement

Assume $\mathsf{MA}(\aleph_1)$. Let $X$ satisfy the
[countable chain condition](../properties/countable-chain-condition.md)
and have only countable nowhere dense subsets. For any map $f$
from $X$ to a second countable $T_1$ space, the set of all $f(x)$
at points $x$ of continuity of $f$ is countable.

## Proof

If the set of such values is uncountable, choose a subspace $E$ of
it with [uncountably many disjoint uncountable relatively closed subsets](martin-disjoint-closed-rows.md)
$E_i$. For each point of $E$ choose one preimage at which $f$ is
continuous. Let $A_i$ be the representatives of $E_i$.

The open sets $\operatorname{int}\overline{A_i}$ are nonempty by
uncountability. For $i\ne j$, no point of $A_i$ lies in
$\overline{A_j}$, since $f$ is continuous there and $E_j$ is closed
in $E$. Thus the open sets are pairwise disjoint, contradicting
the countable chain condition. $\blacksquare$
