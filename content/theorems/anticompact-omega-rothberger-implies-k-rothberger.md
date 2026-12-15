---
name: A space that is anticompact and ω-Rothberger is k-Rothberger
kind: implication
hypotheses:
- anticompact
- omega-rothberger
conclusion: k-rothberger
status: lean
lean: TopologyByExample.ForbiddenTriples.k13_2
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_2 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is anticompact](../properties/anticompact.md) and [is ω-Rothberger](../properties/omega-rothberger.md), then $X$ [is k-Rothberger](../properties/k-rothberger.md).

## Proof

Given a sequence of $k$-covers, each is an $\omega$-cover because
finite sets are compact. The $\omega$-Rothberger property gives one
member of each cover so that every finite set lies in one of the chosen
members. Since every compact set is finite by anticompactness, the
chosen members form a $k$-cover. $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is anticompact and is not k-Rothberger.
* [The empty space](../spaces/empty-space/index.md) is anticompact and is ω-Rothberger.
* [The space of rational numbers](../spaces/rationals/index.md) is not k-Rothberger and is ω-Rothberger.
