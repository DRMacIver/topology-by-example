---
name: 'A $G_\delta$ diagonal from countable fan tightness, a σ-locally finite network and countably compact neighbourhood closures'
kind: general
concerns:
  properties: [sigma-locally-finite-network, locally-relatively-compact, countably-compact, countable-fan-tightness, gdelta-diagonal]
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.diagonal
---
## Statement

Suppose each point of $X$ has a neighbourhood with
[countably compact](../properties/countably-compact.md) closure.
Assume that $X$ has [countable fan tightness](../properties/countable-fan-tightness.md),
a [σ-locally finite network](../properties/sigma-locally-finite-network.md),
and that each converging sequence with its limit is closed.
Then $X$ has a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md).

## Proof

The [square also has a σ-locally finite network](product-sigma-locally-finite-network.md).
Use the [network test](shrinking-network-gdelta.md) at $(x,y)$ with $x\ne y$.
Let the decreasing sets $D_n$ be eventually contained in every
neighbourhood of $(x,y)$. Suppose $(z_n,z_n)\in\overline{D_n}$
for each $n$.

Choose a neighbourhood $V$ of $x$ with countably compact closure.
Eventually $D_n\subseteq V\times X$, so eventually $z_n\in\overline V$.
Take a cluster point $p$ of the sequence. For each coordinate projection
$\pi_i$ and each $m$ we have
$p\in\overline{\pi_i[D_m]}$, since $z_n$ belongs to this closed set
for all $n\ge m$. The [closure test](fan-tightness-shrinking-closures.md)
gives $p=x$ from the first projection and $p=y$ from the second.
This contradicts $x\ne y$. $\blacksquare$
