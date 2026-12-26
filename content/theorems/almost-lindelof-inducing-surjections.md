---
name: Almost Lindelöfness and inducing surjections
kind: general
concerns:
  properties: [almost-lindelof]
status: lean
lean: TopologyByExample.AlmostLindelofSpace.induced_iff
---
## Statement

Let $f:X\to Y$ be a surjection such that the open sets of $X$ are exactly the
inverse images of the open sets of $Y$. Then $X$ is [almost Lindelöf](../properties/almost-lindelof.md)
if and only if $Y$ is almost Lindelöf.

## Proof

*From $X$ to $Y$.* The map $f$ is continuous, so the [continuous image theorem](almost-lindelof-continuous-images.md) applies.

*From $Y$ to $X$.* Write an open cover of $X$ in the form $(f^{-1}(U_i))_{i\in I}$
with $U_i$ open in $Y$. Surjectivity makes $(U_i)$ a cover of $Y$.
Each $f^{-1}(\overline{U_i})$ equals $\overline{f^{-1}(U_i)}$ because every open
neighbourhood is an inverse image and $f$ is onto. Pulling back a countable selection
whose closures cover $Y$ therefore suffices. $\blacksquare$
