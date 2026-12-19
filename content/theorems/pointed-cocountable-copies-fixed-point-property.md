---
name: Fixed points after keeping one point in each outer copy
kind: general
concerns:
  operators: [cocountable-copies]
  properties: [t1, fixed-point-property]
status: lean
lean: TopologyByExample.CocountableCopies.Pointed.fixedPoint
---
## Statement

Let $X$ be a [$T_1$ space](../properties/t1.md) and $p\in X$. In the
space of [cocountable copies](../operators/cocountable-copies.md) of $X$,
keep the central copy and just the point $t_r=s_r(p)$ in each outer
copy $r\in\mathbb{R}$. The resulting subspace $Y$ has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

Identify $X$ with the central copy. Each $t_r$ is isolated in $Y$.
Every neighbourhood of $p$ contains every $t_r$. The set of all $t_r$
is dense, since a neighbourhood of any central point contains all but
countably many of them and $\mathbb{R}$ is uncountable.

Let $f:Y\to Y$ be continuous. Each $f(t_r)$ belongs to every
neighbourhood of $f(p)$, by taking inverse images. If $f(p)=t_s$,
the open singleton $\{t_s\}$ therefore gives $f(t_s)=t_s$.
If $f(p)=p$, then $p$ itself is fixed.

Suppose $f(p)=a\in X\setminus\{p\}$. The intersection of all
neighbourhoods of $a$ is $\{a\}$. Indeed, each other central point
$b$ can be omitted by taking $X\setminus\{b\}$ together with all
the isolated points. To omit $t_s$, take $X\setminus\{p\}$ together
with every $t_r$ except $t_s$. These sets are open since $X$ is
$T_1$. Thus every $f(t_r)$ equals $a$. The singleton $\{a\}$ is
closed in $Y$, so its inverse image is closed and dense. Hence $f$
is constant with value $a$ and fixes $a$. $\blacksquare$
