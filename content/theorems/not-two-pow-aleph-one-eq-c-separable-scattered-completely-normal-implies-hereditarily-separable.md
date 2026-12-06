---
name: 'Under $2^{\aleph_1} > \mathfrak{c}$, separable scattered completely normal spaces are hereditarily separable'
kind: general
status: lean
axioms: [~continuum-power-aleph-one]
lean: TopologyByExample.CompactHausdorff.separable_scattered_completelyNormal_hereditarilySeparable_of_not_two_pow_aleph_one_eq_c
concerns:
  properties: [separable, scattered, completely-normal, hereditarily-separable]
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 7 (Roitman), §2
  - source: juhasz-1980-cardinal
    locator: §2.12
---
## Statement

Assume that [$2^{\aleph_1} \neq \mathfrak{c}$](../axioms/continuum-power-aleph-one.md) (equivalently, $2^{\aleph_1} > \mathfrak{c}$). Every [separable](../properties/separable.md) [scattered](../properties/scattered.md) [completely normal](../properties/completely-normal.md) space is [hereditarily separable](../properties/hereditarily-separable.md).

## Proof

If a scattered space $X$ fails to be hereditarily separable, then it contains a non-separable subspace $S \subseteq X$. By transfinite recursion along $\omega_1$, pick at each stage $\alpha < \omega_1$ a point $x_\alpha$ isolated in the nonempty remainder $S \setminus \overline{\{x_\beta : \beta < \alpha\}}$ (which is nonempty because $S$ is not separable, and has an isolated point because $X$ is scattered). This produces a discrete subset $D = \{x_\alpha : \alpha < \omega_1\} \subseteq X$ of cardinality $\aleph_1$. For every subset $A \subseteq D$, $A$ and $D \setminus A$ are separated in $X$, so complete normality furnishes disjoint open sets separating $A$ and $D \setminus A$. Intersecting with a fixed countable dense subset of $X$ (Jones’s lemma) injects $\mathcal{P}(D)$ into $\mathcal{P}(\mathbb{N})$, yielding $2^{\aleph_1} \le \mathfrak{c}$ and contradicting $2^{\aleph_1} > \mathfrak{c}$. $\blacksquare$
