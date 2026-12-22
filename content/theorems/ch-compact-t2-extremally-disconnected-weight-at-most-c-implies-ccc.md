---
name: Under CH, compact extremally disconnected spaces of weight at most continuum
  satisfy ccc
kind: implication
hypotheses:
- compact
- extremally-disconnected
- weight-at-most-c
conclusion: countable-chain-condition
status: lean
axioms:
- ch
lean: TopologyByExample.CompactHausdorff.ch_compact_t2_extremallyDisconnected_weightAtMostContinuum_ccc
lean_proof: TopologyByExample.CompactHausdorff.ch_compact_t2_extremallyDisconnected_weightAtMostContinuum_ccc
  a1 inferInstance
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Every [compact](../properties/compact.md) [extremally disconnected](../properties/extremally-disconnected.md) space of [weight at most continuum](../properties/weight-at-most-c.md) satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

In any compact space with a topological basis $\mathcal{B}$ of size at most $\mathfrak{c}$, every clopen subset is compact and hence a finite union of elements of $\mathcal{B}$, so there are at most $\max\{\aleph_0, |\mathcal{B}|\} \le \mathfrak{c}$ clopen subsets. If an extremally disconnected space fails the countable chain condition, it admits a family $(U_\alpha)_{\alpha < \omega_1}$ of pairwise disjoint nonempty open sets; then $S \mapsto \overline{\bigcup_{\alpha \in S} U_\alpha}$ injects $\mathcal{P}(\omega_1)$ into the clopen subsets, forcing $2^{\aleph_1} \le \mathfrak{c}$. Under the continuum hypothesis, $2^{\aleph_1} = 2^{\mathfrak{c}} > \mathfrak{c}$, a contradiction. $\blacksquare$
