---
name: A space that is k-Lindelöf and sequentially compact is Markov Menger
kind: implication
hypotheses:
- k-lindelof
- sequentially-compact
conclusion: markov-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T641
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T641 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is k-Lindelöf](../properties/k-lindelof.md) and [is sequentially compact](../properties/sequentially-compact.md), then $X$ [is Markov Menger](../properties/markov-menger.md).

## Proof

$X$ [is Lindelöf](k-lindelof-implies-lindelof.md), [is countably compact](sequentially-compact-implies-countably-compact.md), and [is compact](lindelof-countably-compact-implies-compact.md). It follows that $X$ [is σ-compact](compact-implies-sigma-compact.md) and [is σ-relatively compact](sigma-compact-implies-sigma-relatively-compact.md).

Thus $X$ [is Markov Menger](sigma-relatively-compact-implies-markov-menger.md). $\blacksquare$

## Examples

* [The Rubin-Schori-Walsh space](../spaces/rsw-space/index.md) is k-Lindelöf and is not Markov Menger.
* [The circle](../spaces/circle/index.md) is k-Lindelöf and is sequentially compact.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not Markov Menger and is sequentially compact.
