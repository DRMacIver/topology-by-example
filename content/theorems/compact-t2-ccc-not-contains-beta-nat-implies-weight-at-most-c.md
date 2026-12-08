---
name: Compact Hausdorff ccc spaces without a copy of beta-N have weight at most continuum
kind: implication
hypotheses:
  - compact
  - t2
  - countable-chain-condition
  - ~contains-beta-nat
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.CompactHausdorff.compact_t2_ccc_not_containsBetaNat_weightAtMostContinuum
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 3 (van Douwen) and Chapter 6 (Juhász)
  - source: juhasz-1980-cardinal
    locator: §3.18
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space satisfying the [countable chain condition](../properties/countable-chain-condition.md) that does not [contain a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md) has [weight at most continuum](../properties/weight-at-most-c.md).

## Proof

If a compact Hausdorff space $X$ has weight strictly greater than $\mathfrak{c}$, then $X$ admits a continuous surjection onto $[0, 1]^{\mathfrak{c}^+}$ (Šapirovskiĭ’s theorem, proved via $\pi$-character bounds and a transfinite independent family of regular open sets). Under the countable chain condition, however, any compact Hausdorff space mapping continuously onto $[0, 1]^{\omega_1}$ — and in particular onto $[0, 1]^{\mathfrak{c}^+}$ — contains an independent family of pairs of disjoint closed sets indexed by $\mathfrak{c}$, or directly maps onto $\{0, 1\}^{\mathfrak{c}}$ and hence contains a closed copy of $\beta\mathbb{N}$ by lifting a continuous surjection from $\beta\mathbb{N}$ onto $\{0, 1\}^{\mathfrak{c}}$. Contrapositively, avoiding $\beta\mathbb{N}$ under the countable chain condition forces $w(X) \le \mathfrak{c}$. $\blacksquare$
