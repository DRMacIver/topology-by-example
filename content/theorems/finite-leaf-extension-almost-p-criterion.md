---
name: 'Countable $G_\delta$ sets and the private sequence extension'
kind: general
concerns:
  properties: [countable, almost-p-space]
status: lean
lean: TopologyByExample.FiniteLeafExtension.almostP_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md)
$L(X)$ is an [almost P-space](../properties/almost-p-space.md) if and
only if every nonempty $G_\delta$ set in $X$ is uncountable.

## Proof

If $A\subseteq X$ is a nonempty countable $G_\delta$, the inverse
image of $A$ under the projection $L(X)\to X$ is again a $G_\delta$.
Remove the countably many closed singletons $\{d(x,n)\}$ for $x\in A$
and $n\in\mathbb N$. The remaining copy of $A$ is a nonempty $G_\delta$
with empty interior, since every neighbourhood of an original point
contains added points.

Conversely, let $G=\bigcap_n U_n$ be a nonempty intersection of open
sets with empty interior. It contains no added point, so take an
original $x\in G$. Choose a basic neighbourhood $B(V_n,F_n)$ of $x$
inside each $U_n$. The set $\bigcap_n V_n$ is a $G_\delta$ containing
$x$ in $X$. Every $y$ in this intersection has $d(y,0)\in\bigcup_n F_n$,
since otherwise $d(y,0)$ would belong to $G$. This makes the
intersection countable. $\blacksquare$
