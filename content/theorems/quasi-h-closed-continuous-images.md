---
name: Continuous images of quasi-H-closed spaces
kind: general
concerns:
  properties: [quasi-h-closed]
status: lean
lean: TopologyByExample.QuasiHClosedSpace.image
---
## Statement

If $X$ is [quasi-H-closed](../properties/quasi-h-closed.md) and $f:X\to Y$ is a continuous surjection,
then $Y$ is quasi-H-closed.

## Proof

Pull an open cover of $Y$ back to $X$ and choose a finite family of inverse images
whose closures cover $X$. For each chosen inverse image take one corresponding cover member $U$.
Since $f(\overline{f^{-1}(U)})\subseteq\overline U$ by continuity and $f$ is onto,
the closures of the selected cover members cover $Y$. $\blacksquare$
