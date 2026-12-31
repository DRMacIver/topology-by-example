---
name: Countable tightness of an image covered by a set way below the whole space
kind: general
concerns:
  properties: [countable-tightness, core-compact, t2]
status: lean
lean: TopologyByExample.WayBelowOpen.countablyTight_of_image
---
## Statement

Let $S$ be a closed subspace of a space $X$ of
[countable tightness](../properties/countable-tightness.md), and
$q:S\to Y$ a continuous map into a [Hausdorff](../properties/t2.md)
space. If $V\subseteq X$ satisfies $q[S\cap V]=Y$ and every open
cover of $X$ has a finite subfamily covering $V$, then $Y$ has
countable tightness.

## Proof

Choose a section $s:Y\to S\cap V$ of $q$. Let $y\in\overline A$
for $A\subseteq Y$. The neighbourhoods of $y$ together with $A$
extend to an [ultrafilter](../glossary/filter-and-ultrafilter.md)
$p$ on $Y$. Its image under $s$ contains $V$ and therefore has a
[limit](way-below-open-ultrafilter.md) $x$ in $X$. This point lies
in $\overline{s[A]}\subseteq S$. Continuity gives convergence of $p$
to $q(x)$, so $q(x)=y$ by Hausdorffness.

Choose a countable $D\subseteq s[A]$ with $x\in\overline D$. Then
$q[D]$ is a countable subset of $A$ with $y\in\overline{q[D]}$.
$\blacksquare$
