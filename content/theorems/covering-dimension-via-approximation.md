---
name: 'Covering dimension via approximations of the identity'
kind: general
concerns:
  properties: [normal, finite-dimensional, dim-at-most-one]
status: lean
lean: TopologyByExample.LuzinResolution.Products.dimension_transfer
---
## Statement

Let $X$ be [normal](../properties/normal.md) and let $Y$ have
[covering dimension](../properties/finite-dimensional.md) at most $d$.
Suppose every open neighbourhood $R$ of the diagonal in $X^2$
admits continuous maps $a:X\to Y$ and $b:Y\to X$ with
$(p,b(a(p)))\in R$ for all $p\in X$. Then $X$ has covering
dimension at most $d$.

## Proof

Let $(U_i)$ be a finite open cover of $X$. By normality choose
an open cover $(V_i)$ with $\overline{V_i}\subseteq U_i$.
For instance shrink one member at a time, keeping the closed
set missed by all the others inside that member. Put
$$
R=\bigcap_i\big((U_i\times X)\cup
     (X\times(X\setminus\overline{V_i}))\big).
$$
This is an open neighbourhood of the diagonal, so choose $a,b$
as above. Shrink the open cover $(b^{-1}[V_i])$ of $Y$ to an
open cover $(W_i)$ of multiplicity at most $d+1$. Its inverse
image under $a$ still covers $X$ with the same multiplicity
bound. If $a(p)\in W_i$ then $b(a(p))\in V_i$, so the defining
condition on $R$ gives $p\in U_i$. Thus the inverse image cover
is the required shrinking. $\blacksquare$
