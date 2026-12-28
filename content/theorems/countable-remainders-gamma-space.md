---
name: Adding a countable remainder to a γ-space
kind: general
concerns: {properties: [gamma-space]}
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.of_countable_remainder
---
## Statement

If $X$ has the [Gerlits–Nagy γ property](../properties/gamma-space.md)
and $f:X\to Y$ is continuous with $Y\setminus f[X]$ countable, then
$Y$ has the γ property.

## Proof

When $X$ is nonempty, the range of $f$ together with the ranges of
countably many constant maps from $X$ covers $Y$. Apply the
[theorem on countably many images](gamma-space-countable-images.md).
When $X$ is empty, exhaust $Y$ by increasing finite sets. From any
open $\omega$-cover select for each finite set a member containing it.
Every point is eventually covered and no one member occurs infinitely
often. These selections give a $\gamma$-cover. $\blacksquare$
