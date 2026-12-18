---
name: The two-pole extension of a nonempty space is hyperconnected iff the space is
kind: transfer
operator: two-pole-extension
rule: iff-all
property: hyperconnected
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.TwoPoleExtension.preirreducibleSpace_iff
---
## Statement

If $X$ is nonempty, then its [two-pole extension](../operators/two-pole-extension.md)
$S(X)$ is [hyperconnected](../properties/hyperconnected.md) if and only if $X$ is
hyperconnected.

## Proof

*If $X$ is hyperconnected.* Let $U$ and $V$ be nonempty open sets of $S(X)$. Since $X$ is
nonempty and every open set containing a pole contains all of $X$, both $U \cap X$ and
$V \cap X$ are nonempty open sets of $X$. Because $X$ is hyperconnected,
$(U \cap X) \cap (V \cap X)$ is nonempty, so $U \cap V$ is nonempty.

*If $S(X)$ is hyperconnected.* This holds
[without the nonemptiness hypothesis](two-pole-extension-hyperconnected-reflection.md).
$\blacksquare$

The nonemptiness condition is needed for the forward direction: the empty space is
hyperconnected, while its two-pole extension is the two-point discrete space, which is
not hyperconnected.
