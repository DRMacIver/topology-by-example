---
name: 'Deciding open tests on a nonempty open set'
kind: general
concerns:
  properties: [countable-chain-condition]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.coherent
---
## Statement

Assume $\mathsf{MA}(\aleph_1)$. Suppose $X$ satisfies the countable
chain condition and all its nowhere dense sets are countable.
Let $R$ be a nonempty open set in which every nonempty open subset
is uncountable. Given open sets $U_\alpha$ for $\alpha<\omega_1$,
there are pairwise intersecting open sets $W_\alpha\subseteq R$
such that for every $\beta\le\alpha$,

$$W_\alpha\subseteq\overline{U_\beta}
  \quad\text{or}\quad W_\alpha\cap U_\beta=\varnothing.$$

## Proof

Order the nonempty open subsets of $R$ by reverse inclusion, so
stronger conditions are smaller sets. Two conditions are compatible
if and only if they intersect. This partial order thus satisfies
the countable chain condition.

For each $\alpha$, deciding all tests through $\alpha$ as displayed
is a dense requirement. Indeed, in any condition the
[countably many membership patterns](martin-ccc-membership-patterns.md)
of these tests cannot all have countable fibres. An uncountable
fibre has closure with nonempty interior, which meets the original
condition. This open intersection makes every decision, since
membership in $U_\beta$ throughout a fibre gives inclusion of its
closure in $\overline{U_\beta}$, while nonmembership gives inclusion
in the closed complement.

Use $\mathsf{MA}(\aleph_1)$ to meet these $\aleph_1$ requirements.
Choose one condition from the filter for each requirement.
Directedness guarantees pairwise intersections. $\blacksquare$
