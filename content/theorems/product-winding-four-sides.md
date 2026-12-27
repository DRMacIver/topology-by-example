---
name: A four-sided zero theorem on a product of connected spaces
kind: general
concerns:
  properties: [compact, connected]
status: lean
lean: TopologyByExample.ProductWinding.square
---
## Statement

Let $X$ and $Y$ be connected spaces with $Y$ compact. Take
$p,q\in X$ and $r,s\in Y$. Suppose $f:X\times Y\to\mathbb C$
is continuous and
$$
\operatorname{Re}f(p,y)<0<\operatorname{Re}f(q,y),
\qquad
\operatorname{Im}f(x,r)<0<\operatorname{Im}f(x,s)
$$
for every $x\in X$ and $y\in Y$. Then $f$ vanishes somewhere.

## Proof

The left side $\{p\}\times Y$ maps off the nonnegative real axis.
The other three sides
$$
(X\times\{r\})\cup(\{q\}\times Y)\cup(X\times\{s\})
$$
map off the nonpositive real axis. Their union is connected,
since the first and last both meet the middle one. It contains
$(p,r)$ and $(p,s)$, where the imaginary parts of the values of
$f$ have opposite signs. If $f$ never vanished, this would
contradict the [logarithm branch obstruction](product-winding-branches.md).
$\blacksquare$
