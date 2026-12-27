---
name: 'Realising a sum and a direction'
status: lean
lean: TopologyByExample.leftInverse_escapeTriangle
order: 10
---
## Statement

Write $z_i=f_c^i(z)$, $p_i=z_i+z_{i+1}$ and
$u_i=(z_{i+1}-z_i)/|z_{i+1}-z_i|$. For every $n\ge0$ the map
$$
(c,z)\longmapsto (p_n,u_n)
$$
from $\mathcal E$ to $(\mathbb C\setminus\{0,-1\})\times S^1$
has a continuous right inverse.

## Proof

An escaping orbit never repeats. The identity
$z_{i+2}-z_{i+1}=(z_{i+1}-z_i)p_i$ shows that $p_i$ is neither
$0$ nor $-1$, since these values would give $z_{i+2}=z_{i+1}$
or $z_{i+2}=z_i$.

Fix a sum $p\notin\{0,-1\}$. With $c=p-b^2-b$ the first two terms
starting at $b$ sum to $p$, and
$$
f_c^3(b)=Ab^2+Bb+D,\qquad
A=4p(p+1),\quad B=-2p(p+1)(2p+1)-1,\quad D=p^2(p+1)^2+p.
$$
Set
$$
R=2+\max\left\{|p|,\frac{1+|p(p+2)|}{2|p+1|},
                    \frac{8+|B|+|D|}{|A|}\right\}.
$$
For $|b|\ge R$ the reverse triangle inequality gives
$|f_c^3(b)|>8|b|$. Since $|c|\le |b|^2+2|b|$, this puts the
orbit in the region $|w|>4$, $|w|^2>2|c|$, where the modulus
more than doubles at every step.

Given $u\in S^1$, take $L=2(R+8)+|p|$ and $b=(p-Lu)/2$.
Then $|b|\ge R+8$ and $f_c(b)-b=Lu$. To place $b$ at the
prescribed time, use the inverse branch
$$
g(w)=b\sqrt{(w-c)/b^2}
$$
with the principal square root. For $|w|\le 2|b|$ the radicand
differs from $1$ by at most $4/|b|\le1/2$, since
$|f_c(b)|\le2|b|$. The branch is continuous in all the variables.
Rationalising the difference of the square root and $1$ gives
$|g(w)-b|\le4$, so the disc maps into itself. The required pair
is $(c,g^n(b))$. $\blacksquare$
