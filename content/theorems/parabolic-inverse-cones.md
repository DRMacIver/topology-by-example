---
name: 'Approach to a parabolic point along an inverse branch'
kind: general
status: lean
lean: TopologyByExample.exists_near_zero_in_cone_of_preimages
---
## Statement

Let $S\subseteq\mathbb C$ contain a point with positive real part and
suppose $u+u^2\in S$ implies $u\in S$. For any $\varepsilon,D>0$ some
$u\in S$ satisfies
$$
|u|<\varepsilon,\qquad D|\operatorname{Im}u|<\operatorname{Re}u.
$$

## Proof

Start with $z_0\in S$ of positive real part. Choose $z_{n+1}=u$ with
$u+u^2=z_n$ and $\operatorname{Re}u>0$. Indeed a root of $1+4z_n$ under
squaring has real part greater than one, by taking the root with positive
real part and comparing real parts of the squares. Subtract one and divide
by two. All $z_n$ belong to $S$ and $|u|\le |z_n|$ since $|1+u|\ge 1$.

Write $w_n=1/z_n$. The displacement
$$
w_{n+1}-w_n=\frac1{1+z_{n+1}}
$$
has real part at least $\delta=(1+|z_0|)^{-2}$. Thus
$\operatorname{Re}w_n\to+\infty$ and $z_n\to0$. The imaginary part
of the displacement tends to zero. Eventually
$\operatorname{Re}w_n-D|\operatorname{Im}w_n|$ increases by at least
$\delta/2$ at each step. It becomes positive, and inversion preserves
this inequality, as is seen by multiplying by $|z_n|^2$. $\blacksquare$
