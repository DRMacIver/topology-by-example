---
name: A space that is anticompact and k-Rothberger is ω-Rothberger
kind: implication
hypotheses:
- anticompact
- k-rothberger
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.ForbiddenTriples.k13_3
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_3 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is anticompact](../properties/anticompact.md) and [is k-Rothberger](../properties/k-rothberger.md), then $X$ [is ω-Rothberger](../properties/omega-rothberger.md).

## Proof

Given a sequence of $\omega$-covers, each is a $k$-cover because
anticompactness makes every compact set finite. By the $k$-Rothberger
property, choose one member from each so that the chosen sets form a
$k$-cover. Every finite set is compact, so these choices also form an
$\omega$-cover. $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is anticompact and is k-Rothberger.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is anticompact and is not ω-Rothberger.
* [The circle](../spaces/circle/index.md) is k-Rothberger and is not ω-Rothberger.
