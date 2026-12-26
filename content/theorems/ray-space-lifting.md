---
name: Relative lifting through the ray projection
kind: general
concerns: {operators: [ray-resolution], properties: [alexandrov, t0, metrizable]}
status: lean
lean: TopologyByExample.RaySpace.lifts
---
## Statement

Let $X$ be [Alexandrov](../properties/alexandrov.md) and
[$T_0$](../properties/t0.md). Write $\pi:R(X)\to X$ for the
[ray projection](../operators/ray-resolution.md). For a continuous
map $g:Z\to X$ from a [metrizable space](../properties/metrizable.md)
and a closed subset $A\subseteq Z$, every continuous lift
$v:A\to R(X)$ of $g|_A$ extends to a continuous lift $u$ of $g$.

## Proof

We construct one continuous height function for each label and
give a bound uniform over all labels strictly above a given one.
Fix a compatible metric $d$ on $Z$. Order the labels by
specialisation. The open sets of $X$ are the
[upper sets](ray-space-quotient.md).

*The height for label $q$.* Write $h(a)$ for the height of $v(a)$.
The set
$$
 S_q=\{z:g(z)<q\}\ \cup\ \{a\in A:g(a)\leq q\}
$$
is a union of two closed sets, since strict and nonstrict lower
cones are closed. Prescribe zero on the first set. On the second
prescribe $h(a)$ if $g(a)=q$ and zero otherwise.

These prescriptions agree on the overlap. The second is continuous
because on the rays with labels at most $q$ the function taking
height on ray $q$ and zero elsewhere is continuous. At label $q$
this follows from the ordinary topology on that ray. At a lower
label a small bound in a basic neighbourhood makes the values
arbitrarily small. Thus the pasted prescription is continuous.

Use the [positive extension with a local bound](controlled-positive-extension.md)
to obtain a function $w_q:Z\to[0,\infty)$ agreeing with the
prescription and strictly positive off $S_q$. In particular
$w_q(z)>0$ whenever $g(z)=q$. Put
$$
 u(z)=(g(z),w_{g(z)}(z)).
$$
This lifts $g$ and agrees with $v$ on $A$.

*Continuity across rays.* Fix $x\in Z$, put $p=g(x)$ and take a
basic neighbourhood $B(p,V,b)$ of $u(x)$. Near $x$ the labels
$g(y)$ are at least $p$, by continuity of $g$. Also $w_p(y)\in V$
near $x$, which handles $g(y)=p$.

Choose $\delta>0$ so that $a\in A$ with $d(a,x)<\delta$ and
$g(a)>p$ implies $h(a)<b/2$. If $x\in A$, use continuity of $v$
and a basic neighbourhood with bound $b/2$. Otherwise take a ball
missing $A$.

Now let $d(y,x)<\min(\delta/4,b/2)$ and $q=g(y)>p$. Then
$x\in S_q$. Every prescribed value on $S_q$ within distance
$4d(y,x)$ of $x$ is below $b/2$, by the choice of $\delta$.
The extension bound gives
$$
 w_q(y)<b/2+d(y,x)<b.
$$
This puts $u(y)$ in the required neighbourhood for all higher
labels at once. $\blacksquare$
