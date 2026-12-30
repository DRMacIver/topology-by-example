---
name: Completely regular F-spaces of countable tightness are extremally disconnected
kind: implication
hypotheses: [completely-regular, f-space, countable-tightness]
conclusion: extremally-disconnected
status: lean
lean: TopologyByExample.ExtremalFan.extremal
---
## Statement

Every [completely regular](../properties/completely-regular.md)
[F-space](../properties/f-space.md) of
[countable tightness](../properties/countable-tightness.md)
is [extremally disconnected](../properties/extremally-disconnected.md).

## Proof

Let $x\in\overline U$ with $U$ open. Pick a countable
$A\subseteq U$ whose closure contains $x$. By complete regularity,
each point of $A$ has a cozero neighbourhood contained in $U$.
Their union is a cozero set $V$ since a uniformly convergent sum
of nonnegative defining functions, scaled to be bounded by
$2^{-n}$, is nonzero exactly on the union. Thus
$x\in\overline V$ and $V\subseteq U$.

If $x$ were also in the closure of the exterior
$X\setminus\overline U$, repeating this argument there would yield
disjoint cozero sets with a common closure point. The F-space
property rules this out. Hence every point of $\overline U$ is
interior to $\overline U$. $\blacksquare$
