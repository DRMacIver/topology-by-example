---
name: A space that is anticompact and Markov k-Rothberger is hereditarily Lindelöf
kind: implication
hypotheses:
- anticompact
- markov-k-rothberger
conclusion: hereditarily-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T628
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T628 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is anticompact](../properties/anticompact.md) and [is Markov k-Rothberger](../properties/markov-k-rothberger.md), then $X$ [is hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

$X$ [is hemicompact](markov-k-rothberger-implies-hemicompact.md), [is σ-compact](hemicompact-implies-sigma-compact.md), and [is countable](anticompact-sigma-compact-implies-countable.md). Thus $X$ [is hereditarily Lindelöf](countable-implies-hereditarily-lindelof.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is anticompact and is not hereditarily Lindelöf.
* [The empty space](../spaces/empty-space/index.md) is anticompact and is Markov k-Rothberger.
* [The either–or topology](../spaces/either-or/index.md) is not hereditarily Lindelöf and is Markov k-Rothberger.
