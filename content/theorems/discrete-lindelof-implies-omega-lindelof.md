---
name: A space that is discrete and Lindelöf is ω-Lindelöf
kind: implication
hypotheses:
- discrete
- lindelof
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T426
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T426 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is discrete](../properties/discrete.md) and [is Lindelöf](../properties/lindelof.md), then $X$ [is ω-Lindelöf](../properties/omega-lindelof.md).

## Proof

$X$ [is locally connected](discrete-implies-locally-connected.md), [is zero-dimensional](discrete-implies-zero-dimensional.md), and [is second countable](locally-connected-zero-dimensional-lindelof-implies-second-countable.md). It follows that $X$ [is scattered](discrete-implies-scattered.md), [is countable](scattered-second-countable-implies-countable.md), and [is ω-Rothberger](countable-implies-omega-rothberger.md).

It follows that $X$ [is ω-Menger](omega-rothberger-implies-omega-menger.md). Thus $X$ [is ω-Lindelöf](omega-menger-implies-omega-lindelof.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is discrete and is Lindelöf.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is discrete and is not ω-Lindelöf.
* [The Peng–Wu group](../spaces/peng-wu-group/index.md) is Lindelöf and is not ω-Lindelöf.
