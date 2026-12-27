---
name: 'ω-boundedness under inducing surjections'
kind: general
concerns:
  properties: [omega-bounded]
status: lean
lean: TopologyByExample.CoverDuplications.omegaBounded_iff
---
## Statement

Let $f:X\to Y$ be a surjection for which the open sets of $X$ are
precisely the inverse images of open sets of $Y$.
Then $X$ is [ω-bounded](../properties/omega-bounded.md) if and only
if $Y$ is ω-bounded.

## Proof

For each $B\subseteq X$ one has
$\overline B=f^{-1}[\overline{f[B]}]$, by the correspondence of
open neighbourhoods. Hence $f[\overline B]=\overline{f[B]}$.
A subset of $X$ is compact if and only if its image is compact,
since open covers correspond by inverse image. Thus $B$ has compact
closure if and only if $f[B]$ does. Images of countable sets are
countable and every countable subset of $Y$ occurs as such an
image by choosing one point in each relevant fibre. $\blacksquare$
