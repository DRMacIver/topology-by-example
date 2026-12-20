---
name: 'Every compact integer action has a minimal subsystem'
kind: general
status: lean
lean: TopologyByExample.GlasnerStudy.minimal_subsystem
concerns:
  properties: [compact]
---
## Statement

Let $T$ be a homeomorphism of a nonempty
[compact](../properties/compact.md) space $X$. There is a nonempty
closed set $Y$ with $T(Y)=Y$ in which every two-sided orbit of $T$
is dense.

## Proof

Order the nonempty closed invariant subsets by reverse inclusion.
Each chain has an upper bound given by intersection, using compactness
and invariance under both $T$ and $T^{-1}$. By Zorn's lemma there is
a minimal nonempty closed invariant subset $Y$ under inclusion. For
$x\in Y$ the closure of $\{T^nx:n\in\mathbb Z\}$ is another such
subset contained in $Y$, so it equals $Y$. $\blacksquare$
