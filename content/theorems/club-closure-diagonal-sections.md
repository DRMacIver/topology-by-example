---
name: Diagonal intersections of clubs control open neighbourhoods of the diagonal
kind: general
concerns: {properties: [gdelta-diagonal]}
status: lean
lean: TopologyByExample.ClubDiagonal.ClubClosure.rows
---
## Statement

Let $a,p:\omega_1\to X$, let $A\subseteq\omega_1$, and let
$S\subseteq\omega_1$ be [stationary](../glossary/club-and-stationary-sets.md).
Suppose that for each uncountable $B\subseteq A$ there is a
[closed unbounded](../glossary/club-and-stationary-sets.md) $C_B$
with
$$
p(c)\in\overline{a[B\cap[0,c)]}\qquad(c\in S\cap C_B).
$$
For every open neighbourhood $U$ of the diagonal in $X^2$,
all but countably many $x\in A$ satisfy
$$
(a(x),a(y))\in U\quad\text{for all but countably many }y\in A.
$$

## Proof

Let $B_x$ consist of the $y\in A$ violating the inclusion, and
let $D$ consist of the $x\in A$ with $B_x$ uncountable. Suppose
$D$ were uncountable. For $x\in D$ take $C_x=C_{B_x}$ and for
other $x$ take $C_x=\omega_1$. The diagonal intersection
$\{c:\forall x<c,\ c\in C_x\}$ is closed unbounded. Pick $c$
in its intersection with $S\cap C_D$.

Choose neighbourhoods $V,W$ of $p(c)$ with $V\times W\subseteq U$.
The choice of $C_D$ gives an $x\in D$ below $c$ with $a(x)\in V$.
Then $c\in C_x$, so some $y\in B_x$ below $c$ satisfies $a(y)\in W$.
This contradicts the definition of $B_x$. $\blacksquare$
