---
name: Reduction to the triangle chamber
kind: general
status: lean
lean: TopologyByExample.TriangleGroups.Signature.covers
---
## Statement

Fix pairwise coprime integers $n_0,n_1,n_2\ge 2$ with $n_1,n_2\ge 7$.
Read indices modulo three. Let
$$
W=\langle s_0,s_1,s_2\mid s_i^2=1,\ (s_{i+1}s_{i+2})^{n_i}=1\rangle.
$$
Set $\alpha_i=\pi/n_i$, $a_i=\cos\alpha_i$, $b_i=1-a_i^2$,
$c_i=a_i+a_{i+1}a_{i+2}$ and
$d=a_0^2+a_1^2+a_2^2+2a_0a_1a_2-1$. Define
$$
f_i(x)=b_i x_i+c_{i+2}x_{i+1}+c_{i+1}x_{i+2},
\qquad (x,y)=\sum_i x_i f_i(y).
$$
Write $P=\{x\in\mathbb R^3:(x,x)=1,\ f_0(x)>0\}$ and
$T=\{x\in P:x_i\ge0\text{ for all }i\}$.
Let $s_i$ negate $x_i$, adding $2a_{i+2}x_i$ to $x_{i+1}$
and $2a_{i+1}x_i$ to $x_{i+2}$, using the old coordinates.
Every point of $P$ can be carried into $T$ by an element of $W$.

## Proof

We have $d>0$ since $a_1,a_2>\cos(\pi/4)$ and $a_0\ge0$.
Expansion gives
$$
f_i(x)^2-b_i(x,x)
=d(x_{i+1}^2+2a_i x_{i+1}x_{i+2}+x_{i+2}^2).
$$
The quadratic form on the right in two variables is positive definite.
The restriction of $(\ ,\ )$ to $f_i=0$ is negative definite, so the
signature is $(1,2)$. The displayed identity gives a unique positive
$f_0$ for each pair $x_1,x_2$ on $P$, then determines $x_0$ linearly.
Thus $P$ is a plane. No $f_i$ vanishes on it, and all are positive
at the positive multiple of $e_0$ on $P$.

The transformation $s_i$ adds $2dx_i$ to $f_i$ and preserves the other
two heights. It preserves the bilinear form and the sheet $P$.
At the vertex $v_i=e_i/\sin\alpha_i$ the two incident reflections
preserve $f_i$. On $(u,v)=(x_{i+1},x_{i+2})$ they act by
$$
(u,v)\mapsto(-u,v+2a_i u),\qquad
(u,v)\mapsto(u+2a_i v,-v).
$$
They preserve $u^2+2a_iuv+v^2$, in which the positive coordinate
rays meet at angle $\alpha_i$. Their product is a rotation through
$2\alpha_i$ up to sign. This verifies the defining relations.

Whenever a coordinate is negative, reflect in its wall. Every step
strictly decreases the sum of the three positive heights. In an infinite
play the sum of the absolute values of the coordinates used would
therefore be finite, since the drop is $2d$ times that absolute value.
Each step changes every coordinate by at most twice this value.
The points would converge to a vector of square one, and every
coordinate used infinitely often would vanish there. At most two
coordinates could therefore be used from some point on. Two reflections
generate a finite dihedral group, incompatible with the strict decrease.
So play stops, necessarily in $T$. $\blacksquare$
