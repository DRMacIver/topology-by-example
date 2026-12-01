---
name: A finite kernel for an uncountable family of finite sets
kind: general
status: lean
lean: TopologyByExample.finiteSupportKernel
---
## Statement

Let $A$ be an uncountable index set and let $F_a$ be a finite set for each $a\in A$.
There is a finite set $R$ such that, for every countable set $B\subseteq A$ and every
countable set $C$ of possible elements, some $a\in A\setminus B$ satisfies
$R\subseteq F_a$ and $F_a\cap C\subseteq R$.

## Proof

First restrict to an uncountable subfamily on which the sizes are bounded by an
integer $n$. Such a subfamily exists because a countable union of countable sets
is countable. Induct on $n$.

If $n=0$, take $R=\varnothing$. Otherwise, if some element $x$ belongs to
uncountably many members, restrict to those members and remove $x$. Apply the
induction hypothesis and then restore $x$ to the resulting kernel.

If every element belongs to only countably many members, take $R=\varnothing$.
For countable $C$, only countably many indices have $F_a\cap C\ne\varnothing$.
Together with $B$ these exclude only countably many indices, so an eligible index
remains. $\blacksquare$
