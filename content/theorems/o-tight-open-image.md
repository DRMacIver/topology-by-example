---
name: Countable $o$-tightness passes to continuous open images
kind: general
concerns:
  properties: [countable-tightness]
status: lean
lean: TopologyByExample.FrechetJoin.CountablyOTight.image
---
## Statement

Let $q:X\to Y$ be a continuous open surjection. If $X$ has
[countable $o$-tightness](tight-implies-o-tight.md), so does $Y$.

## Proof

If $y\in\overline{\bigcup\mathcal U}$ for a family of open sets in $Y$,
choose $x$ with $q(x)=y$. Every open neighbourhood of $x$ has open
image containing $y$, so $x$ belongs to the closure of the union of
the open inverse images of the members of $\mathcal U$. Choose a
countable witnessing family upstairs. For each set chosen take an
original member of $\mathcal U$ with that inverse image. By continuity
$y$ is in the closure of the union of the chosen members. $\blacksquare$
