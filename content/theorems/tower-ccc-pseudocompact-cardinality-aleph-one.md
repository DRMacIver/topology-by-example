---
name: 'Small ccc pseudocompact spaces when $\mathfrak t>\aleph_1$'
kind: implication
hypotheses: [completely-regular, pseudocompact, countable-chain-condition, cardinality-aleph-one]
conclusion: compact
axioms: [~tower-number-aleph-one]
status: lean
lean: TopologyByExample.SmallPseudocompact.compact_of_size
lean_proof: 'TopologyByExample.SmallPseudocompact.compact_of_size a1 h3 h4'
---
## Statement

Assume that [the tower number exceeds $\aleph_1$](../axioms/tower-number-aleph-one.md).
Every [completely regular](../properties/completely-regular.md)
[pseudocompact](../properties/pseudocompact.md) space of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
satisfying the [countable chain condition](../properties/countable-chain-condition.md)
is [compact](../properties/compact.md).

## Proof

By [Rothberger’s theorem](pseudo-intersection-and-tower-at-aleph-one.md)
the pseudo-intersection number also exceeds $\aleph_1$.
Apply the [compactness bound for ccc spaces](small-pseudocompact-ccc.md).
$\blacksquare$
