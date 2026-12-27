---
name: 'Local $\pi$-character'
order: 20
status: lean
lean: TopologyByExample.Leptin.local_pi
---
## Statement

At every point of $Y$, the local $\pi$-character equals the
weight of $Y$.

## Proof

A base restricts to a local $\pi$-base at each point. Conversely,
the [cofinality argument](weight.md) uses only a nonempty open
set inside each neighbourhood of $x$, without requiring that the
smaller open set contain $x$. Thus any local $\pi$-base yields
a cofinal family of countable sets of at most the same size.
Such a family cannot be countable since its union contains $I$.
The weight bound follows. $\blacksquare$
