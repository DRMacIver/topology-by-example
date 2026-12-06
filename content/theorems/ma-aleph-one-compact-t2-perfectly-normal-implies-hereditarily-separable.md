---
name: 'Under $\mathsf{MA}(\aleph_1)$, perfectly normal compact Hausdorff spaces are hereditarily separable'
kind: general
status: lean
axioms: [martins-axiom-aleph-one]
lean: TopologyByExample.CompactHausdorff.maAlephOne_compact_t2_perfectlyNormal_hereditarilySeparable
concerns:
  properties: [compact, t2, perfectly-normal, hereditarily-separable]
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 7 (Roitman), §4
  - source: encyclopedia-general-topology
    locator: L-spaces and S-spaces
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md). Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [perfectly normal](../properties/perfectly-normal.md) space is [hereditarily separable](../properties/hereditarily-separable.md).

## Proof

Every compact Hausdorff perfectly normal space $X$ is hereditarily Lindelöf. Under $\mathsf{MA}(\aleph_1)$, no nonempty compact Hausdorff ccc space can be covered by $\aleph_1$ closed nowhere dense subsets (proved by applying $\mathsf{MA}(\aleph_1)$ to a countable-stage ccc poset of nonempty open sets shrinking into dense open sets). If $X$ were not hereditarily separable, it would contain an uncountable left-separated subspace $\{x_\alpha : \alpha < \omega_1\}$ with open neighbourhoods $U_\alpha \ni x_\alpha$ avoiding $\{x_\beta : \beta < \alpha\}$; passing to the nonempty closed subspace $K = \bigcap_{\alpha < \omega_1} \overline{\{x_\beta : \beta \ge \alpha\}}$ (compact Hausdorff and ccc since $X$ is hereditarily Lindelöf), the sets $K \cap \overline{\{x_\beta : \beta < \alpha\}}$ would form $\aleph_1$ closed nowhere dense subsets covering $K$, contradicting the Baire property for $\aleph_1$ closed nowhere dense sets under $\mathsf{MA}(\aleph_1)$. $\blacksquare$
