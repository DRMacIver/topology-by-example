---
name: Clopen sets and σ-compact neighbourhoods under inducing surjections
kind: general
concerns:
  properties: [countably-many-clopen-sets, locally-sigma-compact]
status: lean
lean: TopologyByExample.clopens_sigmaCompact_agreement
---
## Statement

Let $f:X\to Y$ be onto and let the open sets of $X$ be exactly the
inverse images of open sets of $Y$. Then $X$ has
[countably many clopen sets](../properties/countably-many-clopen-sets.md)
if and only if $Y$ does, and $X$ is
[locally σ-compact](../properties/locally-sigma-compact.md) if and
only if $Y$ is.

## Proof

Taking inverse images gives a bijection on open sets, with inverse
given by taking images. It commutes with complementation, so the
bijection restricts to a bijection on clopen sets.

For any $A\subseteq X$, the set $A$ is compact if and only if
$f(A)$ is. The forward implication follows from continuity. For the
converse, write an open cover of $A$ by sets open in $X$ as inverse
images. The corresponding open sets of $Y$ cover $f(A)$, so finitely
many suffice.

Likewise $A$ is σ-compact if and only if $f(A)$ is. In one direction
take images of a countable compact cover. In the other, write $f(A)$
as a countable union of compact sets $K$. For each one take
$A\cap f^{-1}(K)$, whose image is $K$. Finally, $f$ carries
neighbourhoods to neighbourhoods because it is open, and inverse
images of neighbourhoods of $f(x)$ are neighbourhoods of $x$.
$\blacksquare$
