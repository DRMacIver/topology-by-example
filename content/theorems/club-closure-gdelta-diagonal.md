---
name: Constancy on a level from club accumulation and a Gδ diagonal
kind: general
concerns: {properties: [gdelta-diagonal, functionally-countable]}
status: lean
lean: TopologyByExample.ClubDiagonal.ClubClosure.constant
---
## Statement

Let $X$ have a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md).
Let $a,p:\omega_1\to X$, let $A\subseteq\omega_1$ be uncountable,
and let $S\subseteq\omega_1$ be [stationary](../glossary/club-and-stationary-sets.md).
Suppose each uncountable $B\subseteq A$ admits a
[closed unbounded](../glossary/club-and-stationary-sets.md) $C_B$ with
$$
p(c)\in\overline{a[B\cap[0,c)]}\qquad(c\in S\cap C_B).
$$
Then there is a $y\in X$ such that $a(x)=y$ for all but countably
many $x\in A$.

## Proof

Write the diagonal as $\bigcap_n U_n$ with $U_n$ open. By the
[diagonal intersection argument](club-closure-diagonal-sections.md)
there are only countably many $x\in A$ for which
$(a(x),a(y))\notin U_n$ for uncountably many $y\in A$, for each
fixed $n$. Choose $x$ outside all these exceptional sets. For all
but countably many $y\in A$, the pair $(a(x),a(y))$ belongs to
every $U_n$, giving $a(y)=a(x)$. $\blacksquare$
