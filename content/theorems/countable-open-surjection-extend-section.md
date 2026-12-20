---
name: Extending sections of open maps over a countable zero-dimensional space
kind: general
concerns:
  properties: [countable, zero-dimensional, t1, first-countable]
status: lean
lean: TopologyByExample.DispersionCosets.extend_section
---
## Statement

Let $f:X\to Y$ be an open surjection onto a
[countable](../properties/countable.md)
[zero-dimensional](../properties/zero-dimensional.md)
[$T_1$](../properties/t1.md) space. For each $x\in X$ suppose there
are neighbourhoods $B_i(x)$, $i\in\mathbb N$, such that every
neighbourhood of $x$ contains
$$
B_i(x)\cap f^{-1}(V)
$$
for some $i$ and some neighbourhood $V$ of $f(x)$. Any continuous
section over a closed subset of $Y$ extends to a continuous section
over $Y$. A section on $E$ is a map $p:E\to X$ with $f(p(y))=y$
for all $y\in E$.

## Proof

Fix the given section $p$ on the closed set $E$. If $Y$ is empty
there is nothing to prove. List $Y\times\mathbb N$ in a sequence.
Maintain a lift $s(y)$ of every $y$, equal to $p(y)$ on $E$, and an
open set $A(y)$ about $s(y)$. The assignment $A$ is locally constant
and initially $A(y)=X$.

At $(y,i)$ choose an open neighbourhood $U$ of $s(y)$ inside
$A(y)\cap B_i(s(y))$. Take a clopen neighbourhood $C$ of $y$ in
$f(U)$ on which $A$ is constant. Shrink $C$, keeping it clopen, to
exclude all previously visited points except $y$ and to ensure
$p(C\cap E)\subseteq U$. This is possible by the $T_1$ property and
continuity of $p$ if $y\in E$. Otherwise we can avoid $E$ altogether.
On $C$ replace the permissible open set by $U$ and choose lifts in
$U$, keeping the old values on $E$ and at $y$. Outside $C$ change
nothing.

Each lift is permanent from its first visit. The permanent values
$g(z)$ lie in every earlier permissible set at $z$ since these sets
only shrink. Given a neighbourhood $W$ of $g(y)$, choose $i,V$ with
$B_i(g(y))\cap f^{-1}(V)\subseteq W$. At the step $(y,i)$ the lift
of $y$ already equals $g(y)$. Its clopen set $C$ satisfies
$g(C\cap V)\subseteq W$. Thus $g$ is continuous. $\blacksquare$
