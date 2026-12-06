---
name: Compact Hausdorff radial ccc spaces have cardinality at most continuum
kind: implication
hypotheses: [compact, t2, radial, countable-chain-condition]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.CompactHausdorff.compact_t2_radial_ccc_cardAtMostContinuum
references:
  - source: encyclopedia-general-topology
    locator: d-4, p. 165
  - source: juhasz-1980-cardinal
    locator: §3
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [radial](../properties/radial.md) space satisfying the [countable chain condition](../properties/countable-chain-condition.md) has [cardinality at most continuum](../properties/cardinality-at-most-c.md).

## Proof

Every compact Hausdorff radial space is sequentially compact. By Šapirovskiĭ's splitting theorem, every nonempty compact Hausdorff sequentially compact space has a point admitting a local $\pi$-base of cardinality at most $\mathfrak{c}$ (otherwise transfinite recursion produces an independent family of disjoint closed pairs of size $\mathfrak{c}$, contradicting sequential compactness). Applying this to closures of nonempty open sets yields a dense set $Y$ of points with local $\pi$-character at most $\mathfrak{c}$, and an $\omega_1$-step closure using the countable chain condition produces a dense subset $D \subseteq Y$ of cardinality at most $\mathfrak{c}$. By the radial ccc cardinality bound $|X| \le (\max\{\aleph_0, |D|\})^{\aleph_0}$, it follows that $|X| \le \mathfrak{c}^{\aleph_0} = \mathfrak{c}$. $\blacksquare$
