---
name: 'Under $\mathsf{MA}(\aleph_1)$, hereditarily separable compact Hausdorff spaces are perfectly normal'
kind: general
status: lean
axioms: [martins-axiom-aleph-one]
lean: TopologyByExample.CompactHausdorff.maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal
concerns:
  properties: [compact, t2, hereditarily-separable, perfectly-normal]
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 7 (Roitman), §4
  - source: encyclopedia-general-topology
    locator: L-spaces and S-spaces
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md). Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [hereditarily separable](../properties/hereditarily-separable.md) space is [perfectly normal](../properties/perfectly-normal.md).

## Proof

Since every compact Hausdorff hereditarily Lindelöf space is perfectly normal, it suffices to show that every compact Hausdorff hereditarily separable space $X$ is hereditarily Lindelöf under $\mathsf{MA}(\aleph_1)$ (Szentmiklóssy’s theorem). Suppose for contradiction that $X$ fails to be hereditarily Lindelöf; then $X$ contains an uncountable right-separated subspace $\{x_\alpha : \alpha < \omega_1\}$ with open neighbourhoods $U_\alpha \ni x_\alpha$ avoiding $\{x_\beta : \beta > \alpha\}$. For each $\alpha < \omega_1$, shrink $U_\alpha$ to an open neighbourhood $V_\alpha$ with $\overline{V_\alpha} \subseteq U_\alpha$.

Define a poset $P$ whose conditions are finite subsets $p \subseteq \omega_1$ ordered by reverse inclusion, subject to the requirement that each $V_\alpha$ ($\alpha \in p$) avoids $\{x_\beta : \beta \in p,\, \beta > \alpha\}$ and the corresponding dual condition holds, so that a generic filter meeting $\aleph_1$ cofinal dense sets produces an uncountable discrete subspace of $X$, contradicting hereditary separability. If $P$ satisfies the countable chain condition, $\mathsf{MA}(\aleph_1)$ furnishes such a filter. Otherwise $P$ has an uncountable antichain of finite sets, which by the $\Delta$-system lemma can be thinned to a pairwise disjoint uncountable family of $n$-tuples ($n \ge 1$). Inducting on the minimal tuple size $n$ and using hereditary separability of $X$ to separate a single coordinate while shrinking open neighbourhoods in $X^n$ forces two distinct petals to be compatible, contradicting that they form an antichain. $\blacksquare$
