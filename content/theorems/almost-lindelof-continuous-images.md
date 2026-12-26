---
name: Continuous images of almost Lindelöf spaces
kind: general
concerns:
  properties: [almost-lindelof]
status: lean
lean: TopologyByExample.AlmostLindelofSpace.image
---
## Statement

If $X$ is [almost Lindelöf](../properties/almost-lindelof.md) and $f:X\to Y$ is a continuous surjection,
then $Y$ is almost Lindelöf.

## Proof

Pull an open cover of $Y$ back to $X$ and choose a countable family of inverse images
whose closures cover $X$. For each chosen inverse image take one corresponding cover member $U$.
Since $f(\overline{f^{-1}(U)})\subseteq\overline U$ by continuity and $f$ is onto,
the closures of the selected cover members cover $Y$. $\blacksquare$
