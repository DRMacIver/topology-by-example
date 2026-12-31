---
name: 'Closed sets are $G_\delta$ under countable fan tightness, a σ-locally finite network and countably compact neighbourhood closures'
kind: general
concerns:
  properties: [sigma-locally-finite-network, locally-relatively-compact, countably-compact, countable-fan-tightness, gdelta-space]
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.gdeltaSpace
---
## Statement

Suppose each point of $X$ has a neighbourhood with
[countably compact](../properties/countably-compact.md) closure.
Assume that $X$ has [countable fan tightness](../properties/countable-fan-tightness.md),
a [σ-locally finite network](../properties/sigma-locally-finite-network.md),
and that each converging sequence with its limit is closed.
Then $X$ is a [$G_\delta$ space](../properties/gdelta-space.md).

## Proof

For a closed set $S$ use the [network test](shrinking-network-gdelta.md).
Suppose $x\notin S$ and decreasing sets $D_n$ are eventually contained
in every neighbourhood of $x$. Choose a neighbourhood $V$ of $x$ with
countably compact closure. From some point on all the
$\overline{D_n}$ lie in $\overline V$. The
[countably compact set argument](fan-tightness-network-compact-gdelta.md)
applied to $S\cap\overline V$ gives the required disjointness.
$\blacksquare$
