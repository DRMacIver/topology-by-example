---
name: 'Under $\mathsf{MA}(\aleph_1)$, hereditarily collectionwise normal $\omega$-bounded $R_1$ spaces have $\alpha_1$'
kind: implication
hypotheses: [r1, hereditarily-collectionwise-normal, omega-bounded]
conclusion: alpha-1
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.bounded_selection
lean_proof: "(@TopologyByExample.AlphaSpread.bounded_selection X t h1 h2 a1 h3).1"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md)
[$\omega$-bounded](../properties/omega-bounded.md)
[$R_1$](../properties/r1.md) space has [$\alpha_1$](../properties/alpha-1.md).

## Proof

Every closed separable subspace is the closure of a countable set,
hence compact by $\omega$-boundedness. It satisfies the
[countable chain condition](separable-implies-countable-chain-condition.md)
and so has [countable spread](ccc-hereditarily-collectionwise-normal-implies-countable-spread.md)
by hereditary collectionwise normality. Thus each such subspace is
[first countable](ma-aleph-one-r1-countable-spread-weakly-locally-compact-hereditarily-lindelof.md).
The [closed separable selection criterion](alpha-countable-closure-selection.md)
gives $\alpha_1$. $\blacksquare$
