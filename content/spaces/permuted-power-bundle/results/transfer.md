---
name: A transfer detecting insertion in one coordinate
order: 6
status: lean
lean: TopologyByExample.TriangleGroups.PermutedPower.split
---
## Statement

Use the [marked cover](marked-cover.md) $B=U/K$. Fix $m\in M$
and define $j_m\colon B\times M\to E$ by putting
$$
j_m([u]_K,x)=[u,y],\qquad
y_i=\begin{cases}x&i=1,\\m&i\ne 1.\end{cases}
$$
Let $e_m(b,x)=(b,m)$. For every degree $n$ and commutative ring
$R$ there is a linear map $T\colon H_n(E;R)\to H_n(B\times M;R)$
such that
$$
T(j_m)_*=\mathrm{id}-(e_m)_*.
$$

## Proof

The tuple $y$ is fixed by $K$, so $j_m$ is well defined. Its
formula is continuous on $U\times M$, and the projection
$r\colon U\times M\to B\times M$ is an open quotient map.
Thus $j_m$ is continuous.

*The family of maps.* For each $i\in L$ choose $t_i\in\Gamma$
with $\rho(t_i)i=1$ and set
$$
w_i\colon U\times M^L\to B\times M,\qquad
w_i(u,y)=([t_i u]_K,y_i).
$$
If $k=\rho(g)^{-1}i$, then $t_i g t_k^{-1}\in K$ since its label
fixes $1$. Thus $w_i(gu,g\cdot y)=w_k(u,y)$.

*The marked coordinate.* Let $a\colon U\times M\to U\times M^L$
send $(u,x)$ to $(u,y)$ with the tuple in the statement.
Writing $\pi\colon U\times M^L\to E$ for the orbit projection gives
$j_m r=\pi a$. The maps $\pi$ and $r$ are quotient coverings by
$\Gamma$ and $K$, respectively, since the neighbourhood condition
in the first factor suffices in each case. We have $w_1 a=r$
because $t_1\in K$. For $i\ne1$ the last coordinate of $w_i a$
is $m$, so $e_m w_i a=w_i a$. The
[transfer for a permuted family](../../../theorems/permuted-family-transfer.md)
now gives the formula. $\blacksquare$
