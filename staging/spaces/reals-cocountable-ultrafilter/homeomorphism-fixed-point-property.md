---
value: true
status: lean
lean: TopologyByExample.UltrafilterOpens.homeomorphismFixedPointProperty
---
*Claim: if $f:A\to A$ is a map without fixed points on a set $A$, then there is a function $c:A\to\{0,1,2,3\}$ with $c(f(x))\ne c(x)$ for
all $x\in A$.*

First let $s\subseteq A$ be finite. By induction on the number of elements of $s$ we find $c$ with $c(f(x))\ne c(x)$ for all
$x\in s$. For $s=\varnothing$ there is nothing to do. If $s\neq\varnothing$, some $x\in s$ satisfies $f(y)=x$ for at most one
$y\in s$, since the preimages in $s$ of the points of $s$ are disjoint and have together at most $|s|$ elements. Take a function $c$ for
$s\setminus\{x\}$ and change its value at $x$ to one that differs from $c(f(x))$ and, if there is a point $y\in s$ with $f(y)=x$, also
from $c(y)$. Here $f(x)\ne x$ and $y\neq x$, so the values at these points do not change. The condition then holds for $x$ and for $y$. For
the other points of $s$ neither the value at the point nor the value at its image has changed.

In general, for every finite $s\subseteq A$ let $C_s$ be the set of all $c\in\{0,1,2,3\}^A$ with $c(f(x))\ne c(x)$ for all $x\in s$. These sets are
closed in the compact product space $\{0,1,2,3\}^A$ and nonempty, and $C_s\cap C_t=C_{s\cup t}$. So they have a common
point, which proves the claim.

Suppose that a homeomorphism $h$ of $X$ has no fixed point, and take $c$ as in the claim for $f=h$. One of the finitely many sets
$U_i=\{x:c(x)=i\}$ belongs to $p$. It is a nonempty open set, and so is $h^{-1}(U_i)$. So there is
$x\in U_i\cap h^{-1}(U_i)$. Then $c(x)=i=c(h(x))$, a contradiction. $\blacksquare$
