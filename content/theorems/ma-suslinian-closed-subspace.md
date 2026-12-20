---
name: 'Martin’s axiom and closed Suslinian subspaces of perfectly normal compacta'
kind: general
status: lean
axioms: [martins-axiom-aleph-one]
references:
  - source: banakh-et-al-suslinian-number
    locator: Corollary 4
    note: Metrizability of Suslinian continua under the Suslin hypothesis
lean: TopologyByExample.Crossing.secondCountable_of_suslinian
concerns:
  properties: [compact, t2, perfectly-normal, second-countable]
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md). Let $X$ be a
[compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
[perfectly normal](../properties/perfectly-normal.md) space in
which for every countable family of open sets there is a continuous
map to $\mathbb R^{\mathbb N}$ such that each nonempty fibre is
connected and every open set in the family is a union of fibres.
If $F$ is closed in $X$ and every disjoint family of compact
connected subsets of $F$ with at least two points each is countable,
then $F$ is [second countable](../properties/second-countable.md).

## Proof

Suppose otherwise. For each $\alpha<\omega_1$, choose a map as
in the hypothesis saturating $X\setminus F$ and the complements
of all previously chosen compact sets $K_\beta$ and marked points
$a_\beta\in K_\beta$. It cannot embed $F$, so by compactness it
has a nondegenerate fibre $K_\alpha$ inside $F$. Mark a point of
it. A later fibre meeting an earlier one must lie inside it and
miss its marked point, giving strict inclusion.

Order the chosen sets by inclusion, smaller sets being stronger.
This reverses the convention in the statement of Martin’s axiom.
Two are compatible exactly when they meet, so the order has the
countable chain condition. Choose a maximal disjoint family of
members each meeting only countably many members of the order.
Some $K_\gamma$ misses this entire countable family. By maximality
every member below $K_\gamma$ meets uncountably many members.
Thus below $K_\gamma$ it is dense open, for each $\xi<\omega_1$,
to be contained in some $K_\alpha$ with $\alpha\geq\xi$.

Martin’s axiom gives a filter meeting these requirements. The
$K_\alpha$ containing filter members have unbounded indices
and meet pairwise, hence form a strictly decreasing chain in
index order. Their open complements have Lindelöf union, since
every open set in $X$ is a countable union of compact sets.
A countable subcover would have bounded indices, contradicting
strict increase of the complements. $\blacksquare$
