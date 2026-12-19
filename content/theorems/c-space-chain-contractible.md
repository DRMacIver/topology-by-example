---
name: Contracting an ultraconnected C-space using one point closure
kind: general
concerns: {properties: [c-space, ultraconnected, contractible]}
status: lean
lean: TopologyByExample.StrongLocalTree.contractible_of_chain
---
## Statement

Let $X$ be an [ultraconnected](../properties/ultraconnected.md)
[$C$-space](../properties/c-space.md), and write $x\le y$ if
$x\in\overline{\{y\}}$. Suppose there is a point $a$ such that any
two points below $a$ are comparable. Then $X$ is
[contractible](../properties/contractible.md).

## Proof

Put $U_b=\operatorname{int}\{t:b\le t\}$. We first show that the sets
$U_b$ for $b\le a$ cover $X$. For $x\in X$, ultraconnectedness gives
$t$ below both $a$ and $x$. The $C$-space property gives $b$ with
$t\in U_b$. Then $b\le t\le a$, and $x\in U_b$ since open sets are
upward closed.

Well-order the points below $a$ in any way. Let $c(x)$ be the first
$b$ with $x\in U_b$. We claim that
$$
y\in U_{c(x)}\quad\Longrightarrow\quad c(x)\le c(y).
$$
Indeed, $c(x)$ and $c(y)$ are comparable. If $c(y)\le c(x)$ then
$U_{c(x)}\subseteq U_{c(y)}$, so $x\in U_{c(y)}$. Now each of $c(x)$
and $c(y)$ was eligible for both choices, forcing them to coincide.

It follows that $c$ is continuous. For any open set containing $c(x)$,
the claim puts the entire neighbourhood $U_{c(x)}$ of $x$ in its
inverse image.

Finally $c(x)\le x$ and $c(x)\le a$ for all $x$. Let $f$ be either the
identity map or the constant map at $a$. Take the homotopy $H(s,x)=f(x)$
for $s<1$ and $H(1,x)=c(x)$. For any open $V$ we have
$c^{-1}(V)\subseteq f^{-1}(V)$, so
$$
H^{-1}(V)=\bigl([0,1)\times f^{-1}(V)\bigr)
\cup\bigl([0,1]\times c^{-1}(V)\bigr)
$$
is open in $[0,1]\times X$. Thus both maps are homotopic to $c$
and hence to each other. $\blacksquare$
