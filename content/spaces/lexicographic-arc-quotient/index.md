---
name: An arc quotient of the connected lexicographic cube
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LexicographicArcQuotient.Space
  module: TopologyByExample.Spaces.LexicographicArcQuotient
forms:
  subject: the arc quotient of the connected lexicographic cube
---
## Definition

Let $X$ be the
[connected lexicographic cube](../connected-lexicographic-cube-kappa/index.md).
Choose a continuous surjection $f:X\to[0,1]$. Such a map exists since
$X$ is a nontrivial connected compact Hausdorff space. By Urysohn's
lemma we can map two distinct points to $0$ and $1$, and connectedness
forces the full interval into the image.

Fix a sequence $(t_n)$ dense in $[0,1]$. Choose $x_n\in X$ with
$f(x_n)=t_n$, put $D=\{x_n:n\in\mathbb N\}$ and let $F=\overline D$.
Form the quotient $q:X\to Q$ by identifying two points of $F$ exactly
when they have the same value of $f$, leaving points outside $F$ in
singleton classes.

## Description

This [compact](compact.md) [Hausdorff](t2.md) quotient is
[connected](connected.md), [sequentially compact](sequentially-compact.md)
and an [almost P-space](almost-p-space.md). The image of $F$ is an
arc and thus contains a [Cantor set](contains-cantor-set.md).
