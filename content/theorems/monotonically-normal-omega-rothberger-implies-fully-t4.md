---
name: A space that is monotonically normal and ω-Rothberger is fully T₄
kind: implication
hypotheses:
- monotonically-normal
- omega-rothberger
conclusion: fully-t4
status: lean
lean: TopologyByExample.ForbiddenTriples.T804
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T804 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is monotonically normal](../properties/monotonically-normal.md) and [is ω-Rothberger](../properties/omega-rothberger.md), then $X$ [is fully T₄](../properties/fully-t4.md).

## Proof

$X$ [is hereditarily collectionwise normal](monotonically-normal-implies-hereditarily-collectionwise-normal.md), [is collectionwise normal](hereditarily-collectionwise-normal-implies-collectionwise-normal.md), and [is normal](collectionwise-normal-implies-normal.md). It follows that $X$ [is T₁](monotonically-normal-implies-t1.md), [is R₀](t1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is regular](completely-regular-implies-regular.md), [is ω-Menger](omega-rothberger-implies-omega-menger.md), and [is ω-Lindelöf](omega-menger-implies-omega-lindelof.md). It follows that $X$ [is Lindelöf](omega-lindelof-implies-lindelof.md) and [is paracompact](regular-lindelof-implies-paracompact.md).

Thus $X$ [is fully T₄](normal-paracompact-implies-fully-t4.md). $\blacksquare$

## Examples

* [Cohen's modified ordinal plank](../spaces/cohen-modified-plank/index.md) is not fully T₄ and is monotonically normal.
* [The gap grid](../spaces/gap-grid/index.md) is not fully T₄ and is ω-Rothberger.
* [The space of rational numbers](../spaces/rationals/index.md) is monotonically normal and is ω-Rothberger.
