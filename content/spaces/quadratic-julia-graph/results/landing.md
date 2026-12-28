---
name: 'Every starting point occurs in a Julia set'
status: lean
lean: TopologyByExample.exists_parameter_landing_on_fixed
order: 2
---
## Statement

Given $z\in\mathbb C$ there are $c,w\in\mathbb C$ with
$\operatorname{Re}w\ge1$, $f_c(w)=w$, $f_c(z)=-w$ and $f_c^2(z)=w$.
In particular $z\in J_c$.

## Proof

Choose $u^2=1+z^2$ with $\operatorname{Re}u\ge0$, set $w=1+u$
and put $c=w-w^2$. Then
$$
z^2+c=u^2-1+1+u-(1+u)^2=-1-u=-w.
$$
Both $w$ and $-w$ map to $w$, whose multiplier has modulus $2|w|\ge2$.
Thus $w$ is repelling and lies on $J_c$. Complete invariance gives
$z\in J_c$. $\blacksquare$
