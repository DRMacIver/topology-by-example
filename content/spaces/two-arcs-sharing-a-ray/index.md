---
name: Two arcs sharing a ray
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SharedRay.Space
  module: TopologyByExample.Spaces.SharedRay
forms:
  subject: the space of two arcs sharing a ray
---
## Definition

Write $J=[-1,1]$, and for $t\ge 0$ let
$$
f_0(t)=\max(-1,\min(1,2\cos t)),\qquad f_1(t)=\max(-1,\min(1,2\sin t)).
$$
The space is the disjoint union $X=Y\cup I_0\cup I_1$ of a ray $Y=[0,\infty)$ and of two arcs
$I_i=\{j_i:j\in J\}$, for $i\in\{0,1\}$. For $V\subseteq J$ and $n\ge 0$ let
$$
P_i(n,V)=\{j_i:j\in V\}\cup\{t\in Y:t>n,\ f_i(t)\in V\}.
$$
The open subsets of $Y$ with its usual topology and the sets $P_i(n,V)$ with $V$ open in $J$ form a base. This is a
base because each $f_i$ is continuous, so the intersection of two of these sets is open in $Y$ or of the form
$P_i(n,V)$.

So $Y$ is an open subspace with its usual topology, and each $I_i$ is a subspace homeomorphic to $J$. Write
$K_i=Y\cup I_i$, which is open.

## Description

The ray oscillates towards both arcs at once. The set $K_0$ is a compact Hausdorff space in which the ray approaches the
arc $I_0$ by the values of $f_0$, and $K_1$ is another, with a different oscillation. Their union $X$ is
[compact](compact.md), [locally compact](locally-compact.md) and [locally Hausdorff](locally-hausdorff.md), but
$K_0\cap K_1=Y$ is not compact, so $X$ is [not coherent](coherent.md).

The two oscillations are independent at the ends of the arcs, in the following sense.

- (∗) For $i\in\{0,1\}$, $j\in J$, $\varepsilon\in\{-1,1\}$ and $n\ge 0$ there is $t>n$ with $f_i(t)=j$ and
  $f_{1-i}(t)=\varepsilon$.

For $i=0$, let $a=\arccos(j/2)$. Then $\sin a=\sqrt{1-j^2/4}\ge\frac12\sqrt3$, so $f_0(t)=j$ and
$f_1(t)=1$ for $t=a+2\pi m$, while $f_0(t)=j$ and $f_1(t)=-1$ for $t=-a+2\pi m$. For $i=1$, let $a=\arcsin(j/2)$ and use
$t=a+2\pi m$ and $t=\pi-a+2\pi m$ in the same way.

By (∗) the space is [not Hausdorff](t2.md). It also follows that all retracts of $X$ [are closed](closed-retracts.md)
and that $X$ is [semiregular](semiregular.md).
