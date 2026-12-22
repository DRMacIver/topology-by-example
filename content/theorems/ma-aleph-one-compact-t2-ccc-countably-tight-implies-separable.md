---
name: Under $\mathsf{MA}(\aleph_1)$, compact Hausdorff ccc countably tight spaces
  are separable
kind: implication
hypotheses:
- compact
- t2
- countable-chain-condition
- countable-tightness
conclusion: separable
status: lean
axioms:
- martins-axiom-aleph-one
lean: TopologyByExample.CompactHausdorff.maAlephOne_compact_t2_ccc_countablyTight_separable
lean_proof: TopologyByExample.CompactHausdorff.maAlephOne_compact_t2_ccc_countablyTight_separable
  h3 a1
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 6 (Juhász), §3
- source: juhasz-1980-cardinal
  locator: §3.18
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md). Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space that satisfies the [countable chain condition](../properties/countable-chain-condition.md) and is [countably tight](../properties/countable-tightness.md) is [separable](../properties/separable.md).

## Proof

Suppose for contradiction that a nonempty compact Hausdorff ccc countably tight space $X$ is not separable. By transfinite recursion along $\omega_1$, pick points $(x_\alpha)_{\alpha < \omega_1}$ and nonempty open sets $U_\alpha \ni x_\alpha$ such that $\overline{U_\alpha}$ is disjoint from $\overline{\{x_\beta : \beta < \alpha\}}$. Under $\mathsf{MA}(\aleph_1)$, every ccc space has caliber $\aleph_1$: applying $\mathsf{MA}(\aleph_1)$ to the finite-support ccc poset of finite subsets $F \subseteq \omega_1$ with $\bigcap_{\alpha \in F} U_\alpha \neq \emptyset$ (whose dense sets force arbitrarily large elements into the generic set) produces an uncountable subset $I \subseteq \omega_1$ such that $\{U_\alpha : \alpha \in I\}$ has the finite intersection property. By compactness of $X$, there exists a point $p \in \bigcap_{\alpha \in I} \overline{U_\alpha}$. In fact, a second application of compactness yields a point $q \in \overline{\{x_\alpha : \alpha \in I\}}$ belonging to $\bigcap_{\alpha \in I} \overline{\{x_\beta : \beta \in I,\, \beta \ge \alpha\}}$. By countable tightness of $X$, $q$ lies in the closure of some countable subset $\{x_\alpha : \alpha \in C\}$ with $C \subseteq I$ countable. Picking $\gamma \in I$ strictly above $\sup C$ gives $q \in \overline{\{x_\beta : \beta < \gamma\}}$, whereas $q \in \overline{U_\gamma}$ (or more directly separating $q$ from $\overline{\{x_\beta : \beta < \gamma\}}$ using the disjoint closed neighbourhoods constructed along $I$), a contradiction. $\blacksquare$
