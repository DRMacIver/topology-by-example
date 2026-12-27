---
name: 'Jordan curves throughout the closed quarter disc'
status: lean
lean: TopologyByExample.isJordanCurve_juliaSet_of_norm_le_quarter
order: 15
when: [quarter-disc]
---
## Statement

If $|c|\le 1/4$ then $J_c$ is a Jordan curve.

## Proof

The disc $|z|<1/2$ is forward invariant and contains $c$. The union
of all its successive inverse images is a connected open subset of
$\operatorname{int}K_c$ by the
[critical value argument](../../filled-quadratic-julia-sets/results/connectedness.md).
Its closure contains $J_c$ by Montel's theorem as in the [circle test](circle.md).
As in the [fixed point case](attracting.md), it therefore suffices to prove
local connectedness.

If $c\ne 1/4$, the third iterate expands on $J_c$. Indeed $|f_c'|\ge 1$
there, and equality at three consecutive points would give
$z^2=c$ and $f_c(z)^2=c$ by equality in the triangle inequality. Thus
$(2c)^2=c$ with $|c|=1/4$. The [ray argument](attracting-landing.md)
now applies for $c\ne1/4$.

*The cusp.* Write $f(z)=z^2+1/4$ and let $L$ consist of the points
$z$ with $|z|,|f(z)|,|f^2(z)|\ge1/2$. This closed set contains the
exterior of $K_{1/4}$. Near $1/2$ it lies strictly to the right of
the vertical through $1/2$, except for $1/2$ itself. To verify this put
$a=\operatorname{Re}z-1/2$ and $r=|z-1/2|^2$. The new values after
one step are
$$
a'=a+2a^2-r,\qquad r'=(1+2a+r)r .
$$
The three conditions give $a+r,a'+r',a''+r''\ge0$. For $a\le0$ and
$r<1/4$ we have $a'\le-r$ and $r'\le2r$. Also
$0\le a''+r''=a'+2a'(a'+r')+(r')^2$, so
$r\le-a'\le(r')^2\le4r^2$. Thus $r=0$.

It follows that distinct $x,y\in L$ sufficiently near $1/2$ have
$|x+y|>1$. The same holds near $-1/2$ by negation. These are the
only points of $L$ of modulus $1/2$, by equality in the triangle
inequality. On any compact part of $L$, all sufficiently close distinct
pairs therefore satisfy $|f(x)-f(y)|>|x-y|$.

On the compact collar $\{G\le1\}\setminus\operatorname{int}K_c\subset L$,
every pair with
distance between a fixed $\varepsilon>0$ and this short-distance threshold
gains a uniform positive amount. Connected ray segments mapping into small
balls stay below the threshold on pulling back, by the intermediate value
theorem. Their diameters tend uniformly to zero since a gain bounded below
cannot persist for arbitrarily many steps in a bounded set. The
[ray tail argument](finite.md) now gives local connectedness at this
parameter too. $\blacksquare$
