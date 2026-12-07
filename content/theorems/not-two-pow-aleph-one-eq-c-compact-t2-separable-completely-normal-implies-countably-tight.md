---
name: 'Under $2^{\aleph_1} > \mathfrak{c}$, separable completely normal compact Hausdorff spaces are countably tight'
kind: general
status: lean
axioms: [~continuum-power-aleph-one]
lean: TopologyByExample.CompactHausdorff.compact_t2_separable_completelyNormal_countablyTight_of_not_two_pow_aleph_one_eq_continuum
concerns:
  properties: [compact, t2, separable, completely-normal, countable-tightness]
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 7 (Roitman) and Chapter 6 (Juhász)
  - source: juhasz-1980-cardinal
    locator: §2.12 and §3.12
---
## Statement

Assume that [$2^{\aleph_1} \neq \mathfrak{c}$](../axioms/continuum-power-aleph-one.md) (equivalently, $2^{\aleph_1} > \mathfrak{c}$). Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [separable](../properties/separable.md) [completely normal](../properties/completely-normal.md) space is [countably tight](../properties/countable-tightness.md).

## Proof

By Arhangel’skiĭ’s free-sequence theorem, if a compact Hausdorff space $X$ fails to be countably tight, then it contains a free sequence $(x_\alpha)_{\alpha < \omega_1}$ of length $\omega_1$, meaning that for every $\alpha < \omega_1$ the closures $\overline{\{x_\beta : \beta < \alpha\}}$ and $\overline{\{x_\beta : \beta \ge \alpha\}}$ are disjoint. In particular, the set $F = \{x_\alpha : \alpha < \omega_1\}$ is discrete of cardinality $\aleph_1$ and satisfies the property that every subset of $F$ is closed in the open subspace $U = X \setminus (\overline{F} \setminus F)$ — in fact, for each subset $S \subseteq F$, $S$ and $F \setminus S$ are separated in $X$. Because $X$ is completely normal, for every $S \subseteq F$ there exist disjoint open sets $G_S \supseteq S$ and $H_S \supseteq F \setminus S$ in $X$. Intersecting $G_S$ with a fixed countable dense subset $D \subseteq X$ gives an injective map $S \mapsto G_S \cap D$ from $\mathcal{P}(F)$ into $\mathcal{P}(D)$ (Jones’s lemma), forcing $2^{\aleph_1} \le 2^{\aleph_0} = \mathfrak{c}$, which contradicts $2^{\aleph_1} > \mathfrak{c}$. $\blacksquare$
