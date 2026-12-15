---
name: A space that has no nontrivial convergent sequence and is sequentially compact is ω-Lindelöf
kind: implication
hypotheses:
- ~has-nontrivial-convergent-sequence
- sequentially-compact
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T144
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T144 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [has no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) and [is sequentially compact](../properties/sequentially-compact.md), then $X$ [is ω-Lindelöf](../properties/omega-lindelof.md).

## Proof

$X$ [is finite](sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence.md), [is countable](finite-implies-countable.md), and [is ω-Rothberger](countable-implies-omega-rothberger.md). It follows that $X$ [is ω-Menger](omega-rothberger-implies-omega-menger.md).

Thus $X$ [is ω-Lindelöf](omega-menger-implies-omega-lindelof.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) has no nontrivial convergent sequence and is not ω-Lindelöf.
* [The empty space](../spaces/empty-space/index.md) has no nontrivial convergent sequence and is sequentially compact.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not ω-Lindelöf and is sequentially compact.
