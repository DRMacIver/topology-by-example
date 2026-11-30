---
name: The tower number is uncountable
kind: general
status: lean
lean: TopologyByExample.aleph_one_le_towerNumber
references:
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Theorem 3.1(a), p. 116", note: '$\omega_1 \le \mathfrak{t}$'}
---
## Statement

The [tower number](../axioms/tower-number-aleph-one.md) satisfies
$\aleph_1 \le \mathfrak{t}$.

## Proof

Let $(T_i)_{i \in L}$ be a tower whose index set $L$ is an ordinal of cardinality
$\mathfrak{t}$. If $L$ were countable, then by the theorem that
[every countable set of indices of a tower is bounded](tower-countable-sets-bounded.md),
applied to $C = L$, some $i \in L$ would satisfy $i < i$. So $L$ is uncountable,
and $\mathfrak{t} \ge \aleph_1$. $\blacksquare$
