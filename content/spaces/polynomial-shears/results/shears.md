---
name: Moving points by polynomial shears
order: 1
status: lean
lean: TopologyByExample.PolynomialShears.move
---
## Statement

Given $a,b$ in an open subset $U$ of the [space](../index.md),
there is a homeomorphism carrying $a$ to $b$ and fixing every
point outside $U$.

## Proof

Consider a polynomial $f$ supported in $U$ and a vector $v$ such
that $f(x+tv)=f(x)$ for all $x,t$. The shear
$$
x\longmapsto x+f(x)v
$$
fixes the complement of $U$, with inverse obtained by replacing
$v$ by $-v$. To check the first condition for the inverse image of
an open set, compose its polynomial with the shear. This is still
a polynomial. For the second, choose the lower bound on the indices
large enough to lie past the support of $v$. The polynomial given by
the second condition then has the same value before and after the
shear. This proves continuity in both directions.

Choose polynomials $f,g$ supported in $U$ with $f(a)=g(b)=1$.
Choose $N$ so large that $a_i=b_i=0$ for $i\ge N$ and both
polynomials depend only on coordinates below $N$.
Take $M,k$ from the second condition and let $w$ be the indicator
of the block $N\le i<M$. Three shears now suffice.

* Use $f$ and $w$ to send $a$ to $a+w$.
* Use $k$ and $b-a$ to send $a+w$ to $b+w$.
* Use the inverse of the shear given by $g$ and $w$ to send $b+w$ to $b$.

In each case the displacement changes only coordinates ignored by
the polynomial. $\blacksquare$
