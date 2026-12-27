---
property: monotonically-normal
value: false
status: lean
lean: TopologyByExample.LeftDeletion.Line.not_monotone
lean_proof: 'by subst I; exact TopologyByExample.LeftDeletion.Line.not_monotone'
when: [dyadic]
---
Suppose $\mu$ is a [monotone normality operator](../../../properties/monotonically-normal.md).
For $t<0$ put $U_t=\mu(t,(-\infty,0))$. Each $U_t$ is an ordinary
$F_\sigma$ set by the [description of open sets](gdelta-space.md), hence measurable. On each window
$W_n=[-2^{-n},0)$, choose finitely many $t\in W_n$ whose sets $U_t$
cover more than half the window by ordinary length. Indeed the
window is [Lindelöf](hereditarily-lindelof.md), so use a countable
subcover and continuity of measure from below.

The set $B$ of chosen centres is countable and finite below each
negative bound. Thus it is an allowed deletion at zero. The set
$\mu(0,\mathbb R\setminus B)$ misses every chosen $U_t$ since
$0\notin(-\infty,0)$ and $t\in B$. But any neighbourhood of zero
contains more than half of every sufficiently late window. For a
basic neighbourhood with deletion $F$ this follows from
$2^n\lambda(F\cap W_n)\to0$ by the [dyadic sum](../index.md).
This contradiction excludes the operator. $\blacksquare$
