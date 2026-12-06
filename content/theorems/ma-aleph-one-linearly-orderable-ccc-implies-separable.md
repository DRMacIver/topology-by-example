---
name: 'Under $\mathsf{MA}(\aleph_1)$, ccc linearly orderable spaces are separable'
kind: general
status: lean
axioms: [martins-axiom-aleph-one]
lean: TopologyByExample.CompactHausdorff.maAlephOne_compact_t2_linearlyOrderable_ccc_separable
concerns:
  properties: [linearly-orderable, countable-chain-condition, separable]
references:
  - source: kunen-1980-independence-proofs
    locator: Chapter II, Theorem 2.13
  - source: halbeisen-2025-combinatorial-set-theory
    locator: Chapter 20
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md). Every [linearly orderable](../properties/linearly-orderable.md) space satisfying the [countable chain condition](../properties/countable-chain-condition.md) is [separable](../properties/separable.md).

## Proof

Suppose $X$ is a nonseparable linearly ordered space satisfying the countable chain condition. By transfinite recursion on $\alpha < \omega_1$, pick points $x_\alpha \in X \setminus \overline{\{x_\beta : \beta < \alpha\}}$, and form the poset $P$ of nonempty maximal open order-convex components of $X \setminus \overline{\{x_\beta : \beta < \alpha\}}$ ordered by reverse inclusion. Every antichain in $P$ corresponds to pairwise disjoint nonempty open subsets of $X$ and is therefore countable, while the sets $D_\alpha$ of components at stage at least $\alpha$ are open dense in $P$. Applying $\mathsf{MA}(\aleph_1)$ yields a filter meeting every $D_\alpha$, producing an uncountable strictly shrinking chain of open intervals whose endpoints generate an uncountable family of pairwise disjoint nonempty open intervals, contradicting the countable chain condition. $\blacksquare$
