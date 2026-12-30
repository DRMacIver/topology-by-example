---
name: 'Successive detours force the radii to exceed any small threshold'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property, path-connected]
status: lean
lean: TopologyByExample.PlanarLipschitz.Displacement.detours
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
and let $f:K\to K$ be continuous without fixed points. Suppose
[displacement data](planar-displacement-scale.md) $a,R_0,A$ exist.
Fix
$\alpha>1$ and $0<r\le R\le R_0$.

There are $n\ge1$, centres $x_0,\ldots,x_n\in K$, partners
$y_0,\ldots,y_{n-1}\in K$ and radii $t_0,\ldots,t_n$ with
$t_0=r$ and $t_n>R$. For every $i<n$,
$$
 r\le t_i\le R,\qquad |x_i-y_i|<2t_i,\qquad
 x_{i+1}\in\{f(x_i),f(y_i)\},\qquad
 t_{i+1}=\frac{\alpha}{2}|f(x_i)-f(y_i)|.
$$
Each image pair is [blocked at scale $r$ and radius $a$](planar-blocked-chains.md).

## Proof

*Generating the balls.* Begin with radius $r$ at every $x\in K$.
Whenever a pair $(x,t)$ has been reached with $t\le R$ and
$y\in K$ satisfies $|x-y|<2t$, check whether $f(x),f(y)$ are blocked.
If they are and $u=\alpha|f(x)-f(y)|/2>r$, allow both $(f(x),u)$
and $(f(y),u)$ as next steps. Each ball reached by finitely many
steps has a finite history of the stated form. Suppose every such
radius stays at most $R$.

*Shrinking the balls.* Take $\max(1/2,1/\alpha)<\beta<1$.
For $x\in K$ let $V_x$ be the union of all reached balls centred
at $x$. Let $W$ be the union of all reached balls after multiplying
their radii by $\beta$. This open set contains $U_{r/2}$, the open
$r/2$-neighbourhood of $K$. It is connected since every constituent
ball meets $K$. Its closure is covered by the $V_x$, because the
gap between the two radii of each ball is at least $(1-\beta)r$.

*The forced overlap.* The [exterior component](planar-exterior-component.md)
of $W$ has frontier in $\overline W$. Apply the
[overlap obstruction](planar-overlap-obstruction.md) with the
[normalised arguments](planar-exterior-arguments.md) for $W$.
This gives $z$ on that frontier and reached balls $B(x,t),B(y,s)$
containing $z$ for which the lifted arguments of the images differ
at $z$ by at least $1/4$. Exchange the centres if necessary to
have $s\le t$. Then $|x-y|<2t$ and $|f(x)-f(y)|<a$. The
[sign test](planar-exterior-sign.md) excludes a path in $W$
joining the images within distance $a$ of either one. Indeed $z$
is farther than $a$ from both by the displacement estimate, and
so is the normalising point.

*The contradiction.* The pair is blocked since $U_{r/2}\subseteq W$.
Both image centres therefore have a reached radius at least
$u=\alpha|f(x)-f(y)|/2$, using the initial balls if $u\le r$.
After shrinking, their radii exceed half the distance between them
when the distance is positive, since $\alpha\beta>1$.
The segment joining the images lies in $W$ and has length less
than $a$. If the images coincide the constant path suffices.
This contradicts the sign test. $\blacksquare$
