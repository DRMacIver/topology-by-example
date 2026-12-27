---
name: 'Interpolating one nearby pair'
order: 29
status: lean
lean: TopologyByExample.JonesGraph.Draft.interpolate
---
## Statement

For the construction use [skew maps](orbits.md)
\[
H(x,y)=(h(x),c(x)y+d(x)),\qquad h(x)=x+u(x),
\]
with $u,u',c-1,d$ continuous and of supremum norm less than $1/2$.
Measure changes by uniform changes of these four functions.
Call such a map an *approximation*. To *freeze* it on a finite set
$P$ of inputs means to keep $h,c,d$ unchanged there.

If $\pi(p)\notin P$, then for any neighbourhood of $H$, all pairs
$(p',q')$ sufficiently near $(p,H(p))$ admit an approximation in
that neighbourhood taking $p'$ to $q'$ and frozen on $P$.

## Proof

The bounds on $u,u'$ ensure $h'>1/2$ and that $h$ is onto.
Take a compactly supported $C^1$ function $\chi$ equal to one near
$\pi(p)$ and zero near $P$. For $p'=(s,t)$ and $q'=(v,w)$ add
\[
(v-h(s))\chi\quad\text{to }h,\qquad
(w-c(s)t-d(s))\chi\quad\text{to }d.
\]
These additions realize the prescribed pair when $\chi(s)=1$.
The coefficients tend to zero, so both changes and the derivative
change of $h$ are arbitrarily small. $\blacksquare$
