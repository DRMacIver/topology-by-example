---
name: Under $2^{\aleph_1} > \mathfrak{c}$, completely normal ccc Corson compacta are
  hereditarily paracompact
kind: implication
hypotheses:
- corson-compact
- countable-chain-condition
- completely-normal
conclusion: hereditarily-paracompact
status: lean
axioms:
- ~continuum-power-aleph-one
lean: TopologyByExample.CompactHausdorff.not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_hereditarilyParacompact
lean_proof: TopologyByExample.CompactHausdorff.not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_hereditarilyParacompact
  h2 a1
references:
- source: encyclopedia-general-topology
  locator: Corson compacta and cardinal invariants
- source: juhasz-1980-cardinal
  locator: §2.12 and §3.18
---
## Statement

Assume that [$2^{\aleph_1} \neq \mathfrak{c}$](../axioms/continuum-power-aleph-one.md) (equivalently, $2^{\aleph_1} > \mathfrak{c}$). Every [Corson compact](../properties/corson-compact.md) [completely normal](../properties/completely-normal.md) space satisfying the [countable chain condition](../properties/countable-chain-condition.md) is [hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

Under $2^{\aleph_1} > \mathfrak{c}$, every completely normal Corson compactum with the countable chain condition has countable spread and, being hereditarily meta-Lindelöf, is hereditarily Lindelöf. Every regular hereditarily Lindelöf space is hereditarily paracompact. $\blacksquare$
