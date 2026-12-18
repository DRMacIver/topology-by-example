---
name: Joining arcs in Hausdorff spaces
kind: general
concerns: {properties: [injectively-path-connected, t2]}
status: lean
lean: TopologyByExample.ArcJoined.trans
---
## Statement

Suppose $x,y,z$ lie in a [Hausdorff](../properties/t2.md) space. If $x$ can be
joined to $y$ and $y$ to $z$ by arcs, then $x$ can be joined to $z$ by an arc
whenever $x\ne z$.

## Proof

If $y = x$, the arc from $y$ to $z$ already joins $x$ to $z$; if $y = z$, the
arc from $x$ to $y$ already joins $x$ to $z$. Suppose now that $y \ne x$ and
$y \ne z$. Let $p : I \to X$ be an arc from $x$ to $y$ and $q : I \to X$ an
arc from $y$ to $z$. Because $X$ is Hausdorff, the compact image $q(I)$ is
closed in $X$. Its inverse image $p^{-1}(q(I))$ is a closed subset of $I$
containing $1$ (as $p(1) = y = q(0)$), so it has a least element $a \in I$.
Choose $b \in I$ with $p(a) = q(b)$.

If $a = 0$, then $x = q(b)$ and $b < 1$ (since $x \ne z = q(1)$), so linearly
reparametrising $q|_{[b, 1]}$ gives an arc from $x$ to $z$. If $b = 1$, then
$p(a) = z$ and $a > 0$ (since $x \ne z$), so linearly reparametrising
$p|_{[0, a]}$ gives an arc from $x$ to $z$. Otherwise $a > 0$ and $b < 1$:
define $r : I \to X$ by $r(t) = p(2 a t)$ for $0 \le t \le 1/2$ and
$r(t) = q(b + (1 - b)(2 t - 1))$ for $1/2 \le t \le 1$. Since $p(a) = q(b)$,
$r$ is continuous by the pasting lemma, joins $x$ to $z$, and is injective
because $p$ and $q$ are injective and $p(s) \notin q(I)$ for all $s < a$. A
continuous injection of $I$ into a Hausdorff space is an embedding, so $r$ is
an arc. $\blacksquare$
