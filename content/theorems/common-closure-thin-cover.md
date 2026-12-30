---
name: An increasing open cover whose members contain only countable closed sets
kind: general
concerns: {properties: [locally-countable, shrinking, second-countable]}
status: lean
lean: TopologyByExample.UltrafilterRows.CommonClosure.chain
---
## Statement

Suppose $X$ is [locally countable](../properties/locally-countable.md)
and $e:X\to Y$ is an injection into a second-countable space. Suppose $e$ satisfies
the [common closure condition](common-closure-countable-intersections.md).
There is an increasing open cover $(U_\alpha)_{\alpha<\omega_1}$ of
$X$ such that each closed subset of $X$ contained in one $U_\alpha$
is countable.

## Proof

Use the [cover by complements of closed tails](locally-countable-tail-cover.md).
If $F$ is closed in $X$ and contained in $U_\alpha$, the closed sets
$F$ and $X\setminus U_\alpha$ are disjoint. Their images have closures
with countable intersection by the
[empty intersection criterion](common-closure-countable-intersections.md),
applied to a sequence repeating these two closed sets. The cover
property and injectivity of $e$ now show that $F$ is countable. $\blacksquare$
