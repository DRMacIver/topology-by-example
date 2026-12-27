---
name: 'Moving a pair of points while fixing marked fibres'
order: 42
status: lean
lean: TopologyByExample.JonesAdditive.Motion.fit
---
## Statement

Let $H=(h,b)$ be a [motion](linear-laws.md) a [step](analytic-increments.md)
of size $c$ from the identity. Let $d>0$ with $c+d\le1/2$.
Mark finitely many real inputs $P$. If $p$ is a plane point with
first coordinate outside $P$, then for every $(q,r)$ sufficiently
close to $(p,H(p))$ there is a motion $G$ one step of size $d$ from
$H$ with $G(q)=r$ and $G=H$ on every vertical over $P$.

## Proof

Use the square $w$ of the [finite product](../../bernstein-colors/results/interpolation.md)
with zero set $P$. It has finite bound, and $w=w'=0$ on $P$.
For $q=(x,y)$ and $r=(s,t)$ set
$$
\alpha=\frac{s-h(x)}{w(x)},\qquad
\beta=\frac{t-((h'(x)+\alpha w'(x))y+b(x))}{w(x)}.
$$
The denominator stays away from zero near the indicated pair,
and both coefficients tend to zero. Hence both $\alpha w$ and
$\beta w$ have bound $d$ sufficiently near that pair.
[Change the motion](analytic-increments.md) to
$(h+\alpha w,b+\beta w)$. The derivative term in $\beta$ accounts
for the change in vertical slope, so the new motion takes $q$ to
$r$ and agrees with $H$ on every marked vertical. $\blacksquare$
