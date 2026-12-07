---
name: '$\mathsf{OCA}$ and $\mathsf{MA}(\aleph_1)$ refute the existence of an NSV ccc tower'
kind: general
status: lean
lean: TopologyByExample.CompactHausdorff.oca_and_maAlephOne_implies_not_existsNSVTower
references:
- source: nyikos-soukup-velickovic-1995
  locator: Theorem 1.1 and Lemma 2.1, pp. 13–15
concerns:
  spaces:
  - nsv-gamma-n-compact
---
## Statement

Under the [Open Coloring Axiom](../axioms/oca.md) together with [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md), [no NSV ccc tower exists](../axioms/nsv-tower.md).

## Proof

Suppose for contradiction that an increasing $\omega_1$-tower $(A_\alpha)_{\alpha < \omega_1}$ on $\mathbb{N}$ satisfies the [NSV ccc tower principle](../axioms/nsv-tower.md). Under [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md), any pair of separated subsets of the associated locally compact $\gamma\mathbb{N}$-space can be separated by applying $\mathsf{MA}(\aleph_1)$ to the ccc partial order $P(A, C)$ for a club $C \subseteq \omega_1$ separating their closures, so this $\gamma\mathbb{N}$-space is completely normal.

On the other hand, coding each $\alpha < \omega_1$ together with a finite-difference witness for its basic neighborhood into a separable metric space and applying the [Open Coloring Axiom](../axioms/oca.md) to the open incompatibility graph shows that no $\gamma\mathbb{N}$-space arising from an increasing $\omega_1$-tower can be completely normal: an uncountable homogeneous set yields separated subsets of $\omega_1$ whose open neighborhoods must intersect in $\mathbb{N}$, while a countable decomposition into anti-homogeneous pieces yields a countable cover of $\omega_1$ by bounded sets. This contradiction refutes the existence of such a tower. $\blacksquare$
