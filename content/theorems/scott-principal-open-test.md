---
name: Principal upper sets detect Scott openness
kind: general
concerns:
  properties: [scott, k1-space]
status: lean
lean: TopologyByExample.isOpen_iff_principal_trace
---
## Statement

Let $X$ have the [Scott topology](../properties/scott.md). Write
$\uparrow x=\{y:x\leq y\}$ in the
[specialisation preorder](../glossary/specialisation-preorder.md).
A subset $U$ of $X$ is open if and only if $U\cap\uparrow x$ is
relatively open in $\uparrow x$ for every $x\in X$.

## Proof

*Open traces imply openness.* For each $x$ take an open $W_x$ in $X$
agreeing with $U$ on $\uparrow x$. If $x\in U$ then $x\in W_x$, so
$\uparrow x\subseteq W_x$ and hence $\uparrow x\subseteq U$.

Let $D$ be a nonempty directed set with supremum $s\in U$. Choose
$x\in D$. Then $s\in W_x$, so Scott openness of $W_x$ gives
$y\in D\cap W_x$. Take $z\in D$ above both $x$ and $y$. This puts
$z$ in $\uparrow x\cap W_x\subseteq U$. Thus $U$ is Scott open.

*Openness implies open traces.* Each intersection is relatively open
by the subspace topology. $\blacksquare$
