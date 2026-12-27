---
name: The continuous idempotent binary operations are projections
status: lean
lean: TopologyByExample.PseudoArcConstruction.operation_eq_projection
---
## Statement

Let $P$ be the pseudo-arc. If $f:P\times P\to P$ is continuous
and $f(x,x)=x$ for all $x$, then either $f(x,y)=x$ for every
$x,y$ or $f(x,y)=y$ for every $x,y$.

## Proof

We first show that at each $x$, either the row $f(x,\cdot)$ or
the column $f(\cdot,x)$ is constant. Suppose otherwise. Choose
$y,z\in P$ with $f(x,y)\ne x$ and $f(z,x)\ne x$. The two maps
$f(\cdot,y)$ and $f(z,\cdot)$
[move a common subcontinuum](moving-a-subcontinuum.md) $B$ of
diameter greater than $8\eta$ to distance at least $\eta$ from $B$,
for some $\eta>0$.

By uniform continuity choose $0<\delta\le\eta$ such that changing
both inputs of $f$ by less than $\delta$ changes its value by less
than $\eta$. Take a [local fold](local-fold.md) in $B$ at these
scales, with [field $W$ and component $D$](fold-winding.md).
On $D\times D$ form the continuous function
$$
F\big((s,t),(s',t')\big)=W\big(f(s,s'),f(t,t')\big).
$$
Each pair in $D$ has entries at distance less than $\delta$, and
a zero of $W$ requires entries at distance greater than $\eta$,
as in the [family argument](folded-families.md). Thus $F$ never
vanishes.

Let $p$ be the left endpoint of the chart, so $(p,p)\in D$.
The section of $F$ obtained by fixing the second pair at $(p,p)$
has a continuous logarithm. Indeed, the maps $f(\cdot,w)$ for
$w\in P$ form a connected family to which the family argument
applies, with $w=y$ moving $B$ away from itself. For the other
section at $(p,p)$ use $f(w,\cdot)$ and $w=z$. Since $D$ is
compact and connected, the
[product theorem](../../../theorems/continuous-logarithms-on-products.md)
gives a continuous logarithm on $D\times D$.

On the diagonal of this product, idempotence gives
$F((s,t),(s,t))=W(s,t)$. This would give a continuous logarithm
of $W$ on $D$, contradicting the
[winding obstruction](fold-winding.md).

If all rows are constant, $f(x,y)=x$. Otherwise some column
$f(\cdot,a)$ is constant with value $a$. A constant row
$f(b,\cdot)$ must have $b=a$, by evaluating at $(b,a)$.
Thus at every $b\ne a$ the column is constant as well, so
$f(x,y)=y$. $\blacksquare$
