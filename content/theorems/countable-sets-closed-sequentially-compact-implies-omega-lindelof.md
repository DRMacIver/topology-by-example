---
name: A space that has all countable subsets closed and is sequentially compact is ω-Lindelöf
kind: implication
hypotheses:
- countable-sets-closed
- sequentially-compact
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T783
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T783 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is sequentially compact](../properties/sequentially-compact.md), then $X$ [is ω-Lindelöf](../properties/omega-lindelof.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is finite](sequentially-discrete-sequentially-compact-implies-finite.md), and [is countable](finite-implies-countable.md). It follows that $X$ [is ω-Rothberger](countable-implies-omega-rothberger.md) and [is ω-Menger](omega-rothberger-implies-omega-menger.md).

Thus $X$ [is ω-Lindelöf](omega-menger-implies-omega-lindelof.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) has all countable subsets closed and is not ω-Lindelöf.
* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and is sequentially compact.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not ω-Lindelöf and is sequentially compact.
