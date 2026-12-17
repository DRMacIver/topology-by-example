---
name: 'Under $2^{\aleph_1} > \mathfrak{c}$, completely normal ccc compact Hausdorff spaces are countably tight'
kind: implication
status: lean
axioms: [~continuum-power-aleph-one]
lean: TopologyByExample.CompactHausdorff.not_two_pow_aleph_one_eq_c_compact_t2_ccc_completelyNormal_countablyTight
lean_proof: TopologyByExample.CompactHausdorff.not_two_pow_aleph_one_eq_c_compact_t2_ccc_completelyNormal_countablyTight h3 a1
hypotheses: [compact, t2, countable-chain-condition, completely-normal]
conclusion: countable-tightness
references:
  - source: juhasz-1980-cardinal
    locator: §2.12 and §3.18
  - source: handbook-set-theoretic-topology
    locator: Chapter 6 (Juhász)
---
## Statement

Assume that [$2^{\aleph_1} \neq \mathfrak{c}$](../axioms/continuum-power-aleph-one.md) (equivalently, $2^{\aleph_1} > \mathfrak{c}$). Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [completely normal](../properties/completely-normal.md) space satisfying the [countable chain condition](../properties/countable-chain-condition.md) is [countably tight](../properties/countable-tightness.md).

## Proof

Every compact Hausdorff completely normal space $X$ with the countable chain condition fails to contain $\beta\mathbb{N}$, so by Šapirovskiĭ’s bound $X$ has weight at most $\mathfrak{c}$ and therefore at most $\mathfrak{c}^{\aleph_0} = \mathfrak{c}$ regular open sets. In any completely normal space, every discrete subset $D \subseteq X$ satisfies $2^{|D|} \le |\mathrm{RO}(X)|$, because disjoint subsets $A$ and $D \setminus A$ are separated in $X$ and mapping $A$ to $\operatorname{int}(\overline{U_A})$ for a separating open neighbourhood $U_A \supseteq A$ injects $\mathcal{P}(D)$ into $\mathrm{RO}(X)$. Under $2^{\aleph_1} > \mathfrak{c}$, this forces every discrete subspace of $X$ to be countable. By Arhangel’skiĭ’s free-sequence theorem, failure of countable tightness in a compact Hausdorff space produces an $\omega_1$-free sequence, whose range is an uncountable discrete subspace of cardinality $\aleph_1$, a contradiction. $\blacksquare$
