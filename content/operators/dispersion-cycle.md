---
name: Dispersion cycle
arity: 1
lean: TopologyByExample.DispersionCycle {arg1}
notation: '\Gamma({arg1})'
phrase: the dispersion cycle of {arg1}
---
## Definition

Let $X$ be a nondegenerate [completely metrizable](../properties/completely-metrizable.md)
space with a [dispersion point](../properties/has-dispersion-point.md) $p$.
Separate $X\setminus\{p\}$ into two nonempty disjoint open sets $U,V$,
and choose $a\in U$, $b\in V$. Such a separation exists since
$X\setminus\{p\}$ is infinite and totally disconnected.

In three disjoint copies $L,R,T$ of $X$, write $L(x),R(x),T(x)$ for
the copies of $x$. Take the quotient by the identifications
$$L(a)=R(b)=T(c), \qquad L(b)=R(a).$$
If $X$ is [rigid](../properties/rigid.md), choose $c$ outside
$\{p,a,b\}$. Otherwise put $c=p$.

The resulting space is the **dispersion cycle** $\Gamma(X)$. Outside
the hypotheses above put $\Gamma(X)=X$.

## Description

The two-copy cycle $L\cup R$ is a retract. Interchanging $L$ and $R$
on this retract gives a [fixed-point-free map](../theorems/dispersion-cycle-fixed-points.md).
Attaching $T$ at the first junction lets us
[control rigidity](../theorems/dispersion-cycle-rigidity.md)
while preserving the [dimension bounds](../theorems/dispersion-cycle-dimension.md).
