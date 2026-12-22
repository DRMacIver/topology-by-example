---
name: Under $2^{\aleph_1} > \mathfrak{c}$, completely normal ccc Corson compacta are
  perfectly normal
kind: implication
hypotheses:
- corson-compact
- countable-chain-condition
- completely-normal
conclusion: perfectly-normal
status: lean
axioms:
- ~continuum-power-aleph-one
lean: TopologyByExample.CompactHausdorff.not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_perfectlyNormal
lean_proof: TopologyByExample.CompactHausdorff.not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_perfectlyNormal
  h2 a1
references:
- source: encyclopedia-general-topology
  locator: Corson compacta and cardinal invariants
- source: juhasz-1980-cardinal
  locator: §2.12 and §3.18
---
## Statement

Assume that [$2^{\aleph_1} \neq \mathfrak{c}$](../axioms/continuum-power-aleph-one.md) (equivalently, $2^{\aleph_1} > \mathfrak{c}$). Every [Corson compact](../properties/corson-compact.md) [completely normal](../properties/completely-normal.md) space satisfying the [countable chain condition](../properties/countable-chain-condition.md) is [perfectly normal](../properties/perfectly-normal.md).

## Proof

A compact Hausdorff completely normal space with the countable chain condition has weight at most $\mathfrak{c}$, and hence at most $\mathfrak{c}^{\aleph_0} = \mathfrak{c}$ regular open sets. In any completely normal space, every discrete subspace $D$ injects its power set into the regular open sets by assigning to each $A \subseteq D$ the interior of the closure of an open neighbourhood separating $A$ from $D \setminus A$; thus $2^{|D|} \le \mathfrak{c} < 2^{\aleph_1}$, so every discrete subspace is countable. Because every Corson compactum is hereditarily meta-Lindelöf, and any hereditarily meta-Lindelöf space with no uncountable discrete subspace is hereditarily Lindelöf, the space is hereditarily Lindelöf and therefore perfectly normal. $\blacksquare$
