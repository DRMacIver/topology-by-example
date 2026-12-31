---
name: 'How nearby sites force a whole interval into the closure'
kind: general
concerns:
  properties: [first-countable, hereditarily-separable]
status: lean
lean: TopologyByExample.LuzinResolution.Over.forced
---
## Statement

In the [resolved prism](resolved-prism.md) $X_E$ let $S\subseteq E$,
$x\in E\cap\operatorname{int}_{\mathbb R}\overline S$ and $K\subseteq X_E$.
If $K$ meets $F_y$ for every $y\in S\setminus\{x\}$, then
$F_x\subseteq\overline K$.

## Proof

Fix $p\in F_x$. For $q\in F_y$ with $y\ne x$, the defining equation gives

$$
z_x(q)=\sin(1/(y-x)).
$$

To meet a basic neighbourhood of $p$, it therefore suffices to find
$y\in S\setminus\{x\}$ close to $x$ with this sine close to $z_x(p)$.

For large positive integers $n$ the numbers

$$
x+\frac{1}{\arcsin(z_x(p))+2\pi n}
$$

lie in $\operatorname{int}\overline S$ and tend to $x$ from the right.
At each the sine has exactly the desired value. By continuity off
$x$ we can perturb one of them to a point of $S$ while keeping both
errors arbitrarily small. Every member of the corresponding fibre
then belongs to the prescribed neighbourhood. $\blacksquare$
