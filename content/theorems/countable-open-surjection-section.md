---
name: Sections of open surjections onto countable zero-dimensional T₁ spaces
kind: general
concerns:
  properties: [first-countable, countable, zero-dimensional, t1]
status: lean
lean: TopologyByExample.DispersionCosets.exists_section
---
## Statement

Let $f:X\to Y$ be an open surjection. Suppose $X$ is
[first countable](../properties/first-countable.md) and $Y$ is
[countable](../properties/countable.md),
[zero-dimensional](../properties/zero-dimensional.md) and
[$T_1$](../properties/t1.md). Then $f$ has a continuous section,
a continuous map $s:Y\to X$ such that $f(s(y))=y$ for all $y$.

## Proof

If $Y$ is empty, take the empty map. Otherwise fix a countable open
neighbourhood base $(B_i(x))_{i\in\mathbb N}$ at each $x\in X$ and list
$Y\times\mathbb N$ in a sequence.

Maintain a choice $s(y)$ of a lift of each $y$, together with an open
set $A(y)$ containing $s(y)$. Require $A$ to be locally constant, so
each $y$ has a neighbourhood on which the set of permitted lifts is
the same. Initially take $A(y)=X$ and arbitrary lifts.

*One step.* At the pair $(y,i)$ take $U=A(y)\cap B_i(s(y))$.
The set $f(U)$ is an open neighbourhood of $y$. Inside it choose a
clopen neighbourhood $V$ of $y$ on which $A$ is constant and which
misses all previously listed first coordinates other than $y$.
This is possible since there are only finitely many such points and
$Y$ is zero-dimensional and $T_1$.

Replace $A(z)$ by $U$ on $V$. For each $z\in V$ choose a lift in $U$,
keeping the lift of $y$. Leave the other lifts and permitted sets
unchanged. The new permitted sets are locally constant and contained
in the old ones. Every previously treated point retains its lift.

*Continuity.* Each lift becomes permanent at its first appearance.
Take the section given by these permanent values. At the step for
$(y,i)$ the lift of $y$ already has its permanent value. The final
lifts throughout the corresponding neighbourhood $V$ must lie in
$B_i(s(y))$ by nesting. This holds for every $i$, giving continuity at $y$. $\blacksquare$
